import 'dart:io';
import 'package:flutter/foundation.dart' show Uint8List, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../data/food_repository.dart';
import '../domain/photo_calorie_estimator_service.dart';

class PhotoCalorieScreen extends ConsumerStatefulWidget {
  final String dateKey;
  final String initialMealSlot;

  const PhotoCalorieScreen({
    super.key,
    required this.dateKey,
    this.initialMealSlot = 'makan_siang',
  });

  @override
  ConsumerState<PhotoCalorieScreen> createState() => _PhotoCalorieScreenState();
}

class _PhotoCalorieScreenState extends ConsumerState<PhotoCalorieScreen> {
  final _estimator = PhotoCalorieEstimatorService();
  final _picker = ImagePicker();

  String? _localPhotoPath;
  Uint8List? _webPhotoBytes;
  bool _savePhotoLocally = true;
  bool _consentToSendPhoto = false;
  bool _analyzing = false;
  String _mealSlot = 'makan_siang';
  String? _statusNotice;
  List<RecognizedFoodCandidate> _unrecognized = [];
  final List<ConfirmedPhotoItem> _confirmedItems = [];

  @override
  void initState() {
    super.initState();
    _mealSlot = widget.initialMealSlot;
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final xfile = await _picker.pickImage(
          source: source, imageQuality: 75, maxWidth: 1024);
      if (xfile == null) return;
      if (kIsWeb) {
        final bytes = await xfile.readAsBytes();
        setState(() {
          _webPhotoBytes = bytes;
          _localPhotoPath = null;
          _statusNotice =
              'Foto siap di memori browser. Pilih "Analisis AI (Opsional)" atau tambahkan makanan secara manual di bawah.';
        });
        return;
      }
      final dir = await getApplicationDocumentsDirectory();
      final dest = p.join(dir.path,
          'meal_${DateTime.now().millisecondsSinceEpoch}${p.extension(xfile.path)}');
      await File(xfile.path).copy(dest);
      setState(() {
        _localPhotoPath = dest;
        _statusNotice =
            'Foto siap. Pilih "Analisis AI (Opsional)" atau langsung tambahkan makanan secara manual di bawah.';
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              source == ImageSource.camera
                  ? 'Izin kamera tidak tersedia. Anda tetap bisa memilih dari galeri atau manual.'
                  : 'Gagal memilih foto: $e',
            ),
          ),
        );
      }
    }
  }

  Future<void> _runRecognition() async {
    if (_localPhotoPath == null && _webPhotoBytes == null) return;
    setState(() => _analyzing = true);

    final bytes =
        kIsWeb ? _webPhotoBytes! : await File(_localPhotoPath!).readAsBytes();
    final foods = await ref.read(foodRepositoryProvider).searchFoods('');
    final recognizer = _consentToSendPhoto
        ? await _estimator.createDefaultOnlineRecognizer()
        : null;

    if (_consentToSendPhoto) {
      await ref.read(profileRepositoryProvider).recordConsent(
            consentType: 'ai_photo_recognition',
            version: 'v1.0',
            accepted: true,
          );
    }

    final res = await _estimator.analyzePhoto(
      imageBytes: bytes,
      localFoods: foods,
      hasExplicitConsent: _consentToSendPhoto,
      onlineRecognizer: recognizer,
    );

    if (!mounted) return;
    setState(() {
      _analyzing = false;
      _statusNotice = res.notice;
      _unrecognized = res.candidates.where((c) => !c.isRecognized).toList();
      for (final c in res.candidates.where((c) => c.isRecognized)) {
        _confirmedItems.add(
            ConfirmedPhotoItem(food: c.matchedFood!, grams: c.estimatedGrams));
      }
    });
  }

  Future<void> _addManualFoodFromDb() async {
    final foods = await ref.read(foodRepositoryProvider).searchFoods('');
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      builder: (ctx) => ListView.builder(
        itemCount: foods.length,
        itemBuilder: (_, i) {
          final f = foods[i];
          return ListTile(
            title: Text(f.name),
            subtitle: Text('${f.kcalPer100g ?? '?'} kkal / 100g'),
            onTap: () {
              setState(() =>
                  _confirmedItems.add(ConfirmedPhotoItem(food: f, grams: 100)));
              Navigator.pop(ctx);
            },
          );
        },
      ),
    );
  }

  Future<void> _saveToDiary() async {
    if (_confirmedItems.isEmpty) return;
    final repo = ref.read(foodRepositoryProvider);
    final est = PhotoCalorieEstimatorService.computeEstimate(_confirmedItems);

    String? savedPath;
    if (!kIsWeb && _localPhotoPath != null) {
      if (_savePhotoLocally) {
        savedPath = _localPhotoPath;
      } else {
        final f = File(_localPhotoPath!);
        if (await f.exists()) await f.delete();
      }
    }

    for (int i = 0; i < _confirmedItems.length; i++) {
      final item = _confirmedItems[i];
      await repo.logFoodEntry(
        dateKey: widget.dateKey,
        mealSlot: _mealSlot,
        food: item.food,
        grams: item.grams,
        overrideDataSource: 'ai_estimated',
        overrideConfidenceLevel: 'estimated',
        estimatedKcalMin: i == 0 ? est.kcalMin : null,
        estimatedKcalMax: i == 0 ? est.kcalMax : null,
        photoPath: i == 0 ? savedPath : null,
        notes: 'Estimasi dari foto (dikonfirmasi pengguna)',
      );
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final est = PhotoCalorieEstimatorService.computeEstimate(_confirmedItems);

    return Scaffold(
      appBar: AppBar(title: const Text('Estimasi Kalori dari Foto')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          const Card(
            color: AppTokens.warningBg,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'Kejujuran Estimasi: Foto tidak dapat mengukur berat atau kalori secara akurat. Hasil di bawah adalah ESTIMASI (rentang kalori) yang dihitung dari database lokal dan WAJIB Anda koreksi sebelum disimpan.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: () => _pickImage(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Ambil Foto (Kamera)'),
              ),
              FilledButton.tonalIcon(
                onPressed: () => _pickImage(ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Pilih dari Galeri'),
              ),
            ],
          ),
          if (_localPhotoPath != null || _webPhotoBytes != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: kIsWeb && _webPhotoBytes != null
                  ? Image.memory(_webPhotoBytes!,
                      height: 180, fit: BoxFit.cover)
                  : Image.file(File(_localPhotoPath!),
                      height: 180, fit: BoxFit.cover),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                  'Simpan foto secara lokal di perangkat bersama catatan'),
              value: _savePhotoLocally,
              onChanged: (v) => setState(() => _savePhotoLocally = v ?? true),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                  'Saya setuju mengirim foto terkompresi ke AI online (opsional) untuk menebak nama makanan'),
              subtitle: const Text(
                  'Tanpa centang ini, aplikasi menggunakan jalur offline/manual.'),
              value: _consentToSendPhoto,
              onChanged: (v) =>
                  setState(() => _consentToSendPhoto = v ?? false),
            ),
            FilledButton.icon(
              onPressed: _analyzing ? null : _runRecognition,
              icon: const Icon(Icons.auto_awesome),
              label: Text(_analyzing
                  ? 'Memproses...'
                  : (_consentToSendPhoto
                      ? 'Kenali Nama Makanan (AI Online)'
                      : 'Lanjut Jalur Offline Manual')),
            ),
          ],
          if (_statusNotice != null) ...[
            const SizedBox(height: 10),
            Card(
              color: AppTokens.infoBg,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child:
                    Text(_statusNotice!, style: const TextStyle(fontSize: 12)),
              ),
            ),
          ],
          if (_unrecognized.isNotEmpty) ...[
            const SizedBox(height: 10),
            Card(
              color: AppTokens.neutralDeviationBg,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  'Item tidak dikenali di database: ${_unrecognized.map((e) => e.rawLabel).join(", ")}. Silakan pilih padanan manual dari database.',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          const Text('Panduan Porsi Visual (Bantuan Manual)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: PhotoCalorieEstimatorService.visualPortionGuides
                  .map((g) => Container(
                        width: 190,
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTokens.surfaceVariant,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(g.label,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 12)),
                            const SizedBox(height: 4),
                            Text(g.description,
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTokens.textSecondary)),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Item Terpilih (Wajib Koreksi)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              TextButton.icon(
                onPressed: _addManualFoodFromDb,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Item'),
              ),
            ],
          ),
          if (_confirmedItems.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                  'Belum ada item. Tambahkan makanan dari database lokal.',
                  style: TextStyle(color: AppTokens.textSecondary)),
            )
          else ...[
            ..._confirmedItems.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                              child: Text(item.food.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600))),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () =>
                                setState(() => _confirmedItems.removeAt(idx)),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Porsi: ${item.grams} g'),
                          Expanded(
                            child: Slider(
                              min: 20,
                              max: 500,
                              divisions: 48,
                              value: item.grams.toDouble().clamp(20, 500),
                              onChanged: (v) => setState(() {
                                _confirmedItems[idx] = ConfirmedPhotoItem(
                                    food: item.food, grams: v.round());
                              }),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            Card(
              color: AppTokens.dataHueTint,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Estimasi dari foto (AI-estimated)',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                        'Rentang Kalori: ${est.kcalMin} – ${est.kcalMax} kkal (titik tengah ${est.totalKcal} kkal)'),
                    Text(
                        'Protein ~${(est.proteinGX10 / 10).toStringAsFixed(1)}g • Karbo ~${(est.carbsGX10 / 10).toStringAsFixed(1)}g • Lemak ~${(est.fatGX10 / 10).toStringAsFixed(1)}g'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _mealSlot,
              decoration:
                  const InputDecoration(labelText: 'Simpan ke waktu makan'),
              items: const [
                DropdownMenuItem(value: 'sarapan', child: Text('Sarapan')),
                DropdownMenuItem(
                    value: 'snack_pagi', child: Text('Snack Pagi')),
                DropdownMenuItem(
                    value: 'makan_siang', child: Text('Makan Siang')),
                DropdownMenuItem(
                    value: 'snack_sore', child: Text('Snack Sore')),
                DropdownMenuItem(
                    value: 'makan_malam', child: Text('Makan Malam')),
                DropdownMenuItem(
                    value: 'snack_malam', child: Text('Snack Malam')),
              ],
              onChanged: (v) => setState(() => _mealSlot = v ?? 'makan_siang'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _saveToDiary,
              icon: const Icon(Icons.check),
              label: const Text('Konfirmasi & Simpan ke Diary'),
            ),
          ],
        ],
      ),
    );
  }
}
