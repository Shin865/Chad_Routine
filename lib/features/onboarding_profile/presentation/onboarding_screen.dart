import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../nutrition/domain/nutrition_calculator_service.dart';
import '../data/profile_repository.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _nameCtrl = TextEditingController(text: 'Pengguna');
  final _ageCtrl = TextEditingController(text: '25');
  final _weightCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();

  BiologicalSex _sex = BiologicalSex.male;
  ActivityLevel _activity = ActivityLevel.light;
  BodyConditionChoice? _bodyChoice = BodyConditionChoice.gainMuscle;
  bool _skipBodyChoice = false;
  String _workoutMode = 'home';
  bool _acceptedDisclaimer = false;
  bool _saving = false;

  final Set<String> _medicalFlags = {};
  final Set<String> _allergies = {};

  static const _medicalOptions = <String, String>{
    'pregnant': 'Sedang hamil',
    'breastfeeding': 'Sedang menyusui',
    'kidney_disease': 'Penyakit ginjal',
    'diabetes': 'Diabetes',
    'heart_disease': 'Penyakit jantung',
    'eating_disorder': 'Riwayat/indikasi gangguan makan',
    'severe_injury': 'Cedera berat',
  };

  static const _allergyOptions = <String>[
    'Telur',
    'Susu',
    'Kacang',
    'Seafood',
    'Kedelai',
    'Gluten',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final age = int.tryParse(_ageCtrl.text.trim());
    if (age == null || age < 10 || age > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Masukkan usia yang valid (10–100 tahun).')),
      );
      return;
    }
    if (!_acceptedDisclaimer) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Harap setujui penafian kesehatan untuk melanjutkan.')),
      );
      return;
    }

    final weight =
        double.tryParse(_weightCtrl.text.trim().replaceAll(',', '.'));
    final height =
        double.tryParse(_heightCtrl.text.trim().replaceAll(',', '.'));

    setState(() => _saving = true);
    try {
      final repo = ref.read(profileRepositoryProvider);
      await repo.recordConsent(
        consentType: 'health_disclaimer',
        version: 'v1.0',
        accepted: true,
      );
      await repo.saveProfileAndRecalculate(
        name:
            _nameCtrl.text.trim().isEmpty ? 'Pengguna' : _nameCtrl.text.trim(),
        age: age,
        sex: _sex,
        activityLevel: _activity,
        bodyConditionChoice: _skipBodyChoice ? null : _bodyChoice,
        weightKg: weight,
        heightCm: height,
        allergies: _allergies.toList(),
        medicalFlags: _medicalFlags.toList(),
        preferredWorkoutMode: _workoutMode,
      );
      if (mounted) {
        context.go('/home');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mulai Personal Health Coach')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          const Text(
            'Semua data disimpan lokal di perangkat Anda (offline-first, tanpa login).',
            style: TextStyle(color: AppTokens.textSecondary),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameCtrl,
            decoration:
                const InputDecoration(labelText: 'Nama panggilan (opsional)'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ageCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Usia (tahun) *'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<BiologicalSex>(
                  value: _sex,
                  decoration:
                      const InputDecoration(labelText: 'Jenis kelamin (rumus)'),
                  items: const [
                    DropdownMenuItem(
                        value: BiologicalSex.male, child: Text('Laki-laki')),
                    DropdownMenuItem(
                        value: BiologicalSex.female, child: Text('Perempuan')),
                  ],
                  onChanged: (v) =>
                      setState(() => _sex = v ?? BiologicalSex.male),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<ActivityLevel>(
            value: _activity,
            decoration:
                const InputDecoration(labelText: 'Tingkat aktivitas harian'),
            items: const [
              DropdownMenuItem(
                  value: ActivityLevel.sedentary,
                  child: Text('Minim gerak / kerja meja')),
              DropdownMenuItem(
                  value: ActivityLevel.light,
                  child: Text('Ringan (olahraga 1–2x/mgg)')),
              DropdownMenuItem(
                  value: ActivityLevel.moderate,
                  child: Text('Sedang (olahraga 3–5x/mgg)')),
              DropdownMenuItem(
                  value: ActivityLevel.active,
                  child: Text('Aktif (olahraga 6–7x/mgg)')),
            ],
            onChanged: (v) =>
                setState(() => _activity = v ?? ActivityLevel.light),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Kondisi tubuh saat ini (penilaian diri, bukan diagnosis)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
              TextButton(
                onPressed: () =>
                    setState(() => _skipBodyChoice = !_skipBodyChoice),
                child: Text(_skipBodyChoice ? 'Pilih kondisi' : 'Lewati'),
              ),
            ],
          ),
          if (!_skipBodyChoice) ...[
            _bodyChoiceCard(
              BodyConditionChoice.gainMuscle,
              'Ingin menambah berat badan/massa otot',
              'Fokus program full body pemula 3 hari/minggu, protein cukup, dan surplus energi bertahap.',
              Icons.fitness_center,
            ),
            const SizedBox(height: 8),
            _bodyChoiceCard(
              BodyConditionChoice.maintain,
              'Merasa sudah sesuai',
              'Fokus menjaga kebugaran, kekuatan otot, dan komposisi tubuh yang seimbang.',
              Icons.balance,
            ),
            const SizedBox(height: 8),
            _bodyChoiceCard(
              BodyConditionChoice.reduceFat,
              'Ingin mengurangi lemak tubuh',
              'Defisit konservatif tanpa memaksa, dipadukan latihan kekuatan untuk menjaga massa otot.',
              Icons.directions_walk,
            ),
          ] else
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                    'Langkah kondisi tubuh dilewati. Default menggunakan pemeliharaan & kebugaran.'),
              ),
            ),
          const SizedBox(height: 20),
          const Text(
            'Berat & Tinggi Badan (OPSIONAL)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 4),
          const Text(
            'Jika dikosongkan, aplikasi tidak akan menebak angka kalori dan otomatis memakai Mode Tanpa Angka Kalori (berbasis porsi seimbang).',
            style: TextStyle(fontSize: 12, color: AppTokens.textSecondary),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _weightCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration:
                      const InputDecoration(labelText: 'Berat (kg, opsional)'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _heightCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration:
                      const InputDecoration(labelText: 'Tinggi (cm, opsional)'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _workoutMode,
            decoration:
                const InputDecoration(labelText: 'Preferensi lokasi latihan'),
            items: const [
              DropdownMenuItem(
                  value: 'home',
                  child: Text('Rumah (Bodyweight / Dumbbell / Band)')),
              DropdownMenuItem(
                  value: 'gym',
                  child: Text('Gym (Mesin / Barbell / Dumbbell / Kabel)')),
            ],
            onChanged: (v) => setState(() => _workoutMode = v ?? 'home'),
          ),
          const SizedBox(height: 16),
          const Text('Alergi / Pantangan Pangan',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: _allergyOptions.map((a) {
              final selected = _allergies.contains(a.toLowerCase());
              return FilterChip(
                label: Text(a),
                selected: selected,
                onSelected: (v) => setState(() {
                  if (v) {
                    _allergies.add(a.toLowerCase());
                  } else {
                    _allergies.remove(a.toLowerCase());
                  }
                }),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const Text('Skrining Kondisi Khusus (opsional)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const Text(
            'Bila ada kondisi di bawah ini, target surplus/defisit otomatis dinonaktifkan demi keselamatan.',
            style: TextStyle(fontSize: 12, color: AppTokens.textSecondary),
          ),
          ..._medicalOptions.entries.map((e) {
            return CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(e.value),
              value: _medicalFlags.contains(e.key),
              onChanged: (v) => setState(() {
                if (v == true) {
                  _medicalFlags.add(e.key);
                } else {
                  _medicalFlags.remove(e.key);
                }
              }),
            );
          }),
          const Divider(),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Saya memahami bahwa aplikasi ini adalah alat bantu edukasi & pencatatan kebugaran, bukan pengganti nasihat medis profesional.',
              style: TextStyle(fontSize: 13),
            ),
            value: _acceptedDisclaimer,
            onChanged: (v) => setState(() => _acceptedDisclaimer = v ?? false),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _submit,
            child: _saving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppTokens.surface),
                  )
                : const Text('Simpan & Mulai'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _bodyChoiceCard(
    BodyConditionChoice choice,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final selected = _bodyChoice == choice;
    return InkWell(
      onTap: () => setState(() => _bodyChoice = choice),
      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppTokens.dataHueTint : AppTokens.surface,
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          border: Border.all(
            color: selected ? AppTokens.primary : AppTokens.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: selected ? AppTokens.primary : AppTokens.textSecondary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: AppTokens.textSecondary)),
                ],
              ),
            ),
            if (selected)
              const Icon(Icons.check_circle, color: AppTokens.primary),
          ],
        ),
      ),
    );
  }
}
