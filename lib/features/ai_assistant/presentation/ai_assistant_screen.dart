import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_tokens.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../domain/ai_assistant_service.dart';

class AiAssistantScreen extends ConsumerStatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  ConsumerState<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends ConsumerState<AiAssistantScreen> {
  final _service = AiAssistantService();
  final _questionCtrl = TextEditingController();
  final _apiKeyCtrl = TextEditingController();
  AiMode _mode = AiMode.localOnly;
  bool _consentGiven = false;
  String _output = '';
  bool _loading = false;

  @override
  void dispose() {
    _questionCtrl.dispose();
    _apiKeyCtrl.dispose();
    super.dispose();
  }

  Future<void> _ask() async {
    final profile = ref.read(activeProfileProvider).valueOrNull;
    final target = ref.read(latestTargetProvider).valueOrNull;
    final summary = target == null
        ? 'Profil belum memiliki target terhitung.'
        : (target.isPortionOnlyMode
            ? 'Mode tanpa angka kalori. Hidrasi target ${target.hydrationMl} ml.'
            : 'Target ${target.targetKcal} kkal, Protein ${target.proteinG}g, Hidrasi ${target.hydrationMl} ml.');
    final allergies = profile == null
        ? <String>[]
        : (jsonDecode(profile.allergiesJson) as List).map((e) => '$e').toList();

    setState(() => _loading = true);
    final res = await _service.generateExplanation(
      mode: _mode,
      deterministicSummary: summary,
      userQuestion: _questionCtrl.text.trim().isEmpty
          ? 'Jelaskan langkah hari ini'
          : _questionCtrl.text.trim(),
      allergies: allergies,
      hasExplicitConsent: _consentGiven,
    );
    if (mounted) {
      setState(() {
        _loading = false;
        _output = res.safeOutput;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asisten AI (Opsional)')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          const Card(
            color: AppTokens.infoBg,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'AI bersifat opsional dan hanya menjelaskan atau merangkum hasil kalkulator deterministik. AI tidak pernah menghitung atau mengubah angka target.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<AiMode>(
            value: _mode,
            decoration: const InputDecoration(labelText: 'Mode Asisten AI'),
            items: const [
              DropdownMenuItem(value: AiMode.off, child: Text('Mati Total')),
              DropdownMenuItem(
                  value: AiMode.localOnly,
                  child: Text('Local-Only (Template Offline)')),
              DropdownMenuItem(
                  value: AiMode.externalApi,
                  child: Text('API Eksternal (Butuh Persetujuan & Key)')),
            ],
            onChanged: (v) => setState(() => _mode = v ?? AiMode.localOnly),
          ),
          if (_mode == AiMode.externalApi) ...[
            const SizedBox(height: 12),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                  'Saya setuju mengirim ringkasan minimal non-identitas ke penyedia API eksternal.'),
              value: _consentGiven,
              onChanged: (v) async {
                setState(() => _consentGiven = v ?? false);
                if (v == true) {
                  await ref.read(profileRepositoryProvider).recordConsent(
                        consentType: 'ai_data_sharing',
                        version: 'v1.0',
                        accepted: true,
                      );
                }
              },
            ),
            TextField(
              controller: _apiKeyCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'API Key (disimpan di FlutterSecureStorage)',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: () async {
                    await _service.saveApiKey(_apiKeyCtrl.text);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('API Key disimpan aman.')),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _questionCtrl,
            decoration: const InputDecoration(
                labelText: 'Tanyakan penjelasan atau alternatif jadwal'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _loading ? null : _ask,
            child: _loading
                ? const CircularProgressIndicator()
                : const Text('Dapatkan Penjelasan'),
          ),
          if (_output.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(_output),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
