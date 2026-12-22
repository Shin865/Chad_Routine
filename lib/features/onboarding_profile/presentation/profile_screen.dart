import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../../nutrition/domain/nutrition_calculator_service.dart';
import '../data/profile_repository.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(activeProfileProvider);
    final targetAsync = ref.watch(latestTargetProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil & Pengaturan'),
        actions: [
          IconButton(
            tooltip: 'Pengaturan & Backup',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, _) => ErrorStateView(message: 'Gagal memuat profil: $e'),
        data: (profile) {
          if (profile == null) {
            return EmptyStateView(
              icon: Icons.person_outline,
              title: 'Profil belum dibuat',
              subtitle:
                  'Lengkapi profil untuk mendapatkan rekomendasi yang sesuai.',
              action: FilledButton(
                onPressed: () => context.go('/onboarding'),
                child: const Text('Isi Profil'),
              ),
            );
          }

          final target = targetAsync.valueOrNull;
          final allergies =
              (jsonDecode(profile.allergiesJson) as List).join(', ');

          return ListView(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTokens.primaryLight,
                            child: Text(
                              profile.name.isNotEmpty
                                  ? profile.name[0].toUpperCase()
                                  : 'P',
                              style: const TextStyle(
                                color: AppTokens.primaryDark,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Usia ${profile.age} thn • ${profile.biologicalSex == 'male' ? 'Laki-laki' : 'Perempuan'} • Mode ${profile.preferredWorkoutMode == 'gym' ? 'Gym' : 'Rumah'}',
                                  style: const TextStyle(
                                      color: AppTokens.textSecondary,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () =>
                                _showEditDialog(context, ref, profile),
                            child: const Text('Ubah'),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Text(
                        'Kondisi tubuh pilihan: ${_bodyChoiceLabel(profile.bodyConditionChoice)}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Berat / Tinggi: ${profile.weightKgX10 != null ? '${profile.weightKgX10! / 10} kg' : 'Belum diisi'} / ${profile.heightCmX10 != null ? '${profile.heightCmX10! / 10} cm' : 'Belum diisi'}',
                        style: const TextStyle(color: AppTokens.textSecondary),
                      ),
                      if (allergies.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text('Alergi/Pantangan: $allergies',
                            style: const TextStyle(
                                color: AppTokens.textSecondary)),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (target != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Target Harian Aktif',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            TextButton.icon(
                              onPressed: () => context.push('/why-this-number'),
                              icon: const Icon(Icons.help_outline, size: 18),
                              label: const Text('Mengapa angka ini?'),
                            ),
                          ],
                        ),
                        if (target.isPortionOnlyMode ||
                            profile.calorieHiddenMode)
                          const Text(
                            'Mode Tanpa Angka Kalori aktif (berbasis porsi seimbang & kebiasaan).',
                            style: TextStyle(color: AppTokens.primaryDark),
                          )
                        else ...[
                          Text(
                            'Kalori: ${IdFormatters.integer(target.targetKcal ?? 0)} kkal • Protein: ${target.proteinG}g • Karbo: ${target.carbsG}g • Lemak: ${target.fatG}g',
                          ),
                        ],
                        const SizedBox(height: 4),
                        Text(
                            'Target Hidrasi: ${IdFormatters.integer(target.hydrationMl)} ml/hari'),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Card(
                child: SwitchListTile(
                  title: const Text('Sembunyikan angka kalori'),
                  subtitle: const Text(
                      'Tampilkan panduan berbasis porsi tanpa angka kalori harian'),
                  value: profile.calorieHiddenMode,
                  onChanged: (v) => ref
                      .read(profileRepositoryProvider)
                      .toggleCalorieHiddenMode(v),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.smart_toy_outlined),
                      title: const Text('Asisten AI (Opsional)'),
                      subtitle: const Text(
                          'Atur mode local-only / mati / API eksternal'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/ai-assistant'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.image_outlined),
                      title: const Text('Atribusi Media Latihan'),
                      subtitle:
                          const Text('Lisensi & sumber seluruh gambar latihan'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/media-attribution'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.backup_outlined),
                      title: const Text('Pengaturan, Ekspor CSV & Backup'),
                      subtitle: const Text(
                          'Backup/restore data lokal, PIN aplikasi, database pangan'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/settings'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _bodyChoiceLabel(String? choice) {
    return switch (choice) {
      'gainMuscle' => 'Ingin menambah berat badan/massa otot',
      'maintain' => 'Merasa sudah sesuai',
      'reduceFat' => 'Ingin mengurangi lemak tubuh',
      _ => 'Dilewati (default pemeliharaan)',
    };
  }

  void _showEditDialog(BuildContext context, WidgetRef ref, dynamic profile) {
    final weightCtrl = TextEditingController(
      text: profile.weightKgX10 != null ? '${profile.weightKgX10 / 10}' : '',
    );
    final heightCtrl = TextEditingController(
      text: profile.heightCmX10 != null ? '${profile.heightCmX10 / 10}' : '',
    );
    BodyConditionChoice? selectedChoice = profile.bodyConditionChoice == null
        ? null
        : BodyConditionChoice.values.firstWhere(
            (e) => e.name == profile.bodyConditionChoice,
            orElse: () => BodyConditionChoice.maintain,
          );
    String workoutMode = profile.preferredWorkoutMode;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Ubah Kondisi Tubuh & Data (Riwayat Tetap Aman)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<BodyConditionChoice?>(
                value: selectedChoice,
                decoration:
                    const InputDecoration(labelText: 'Kondisi tubuh pilihan'),
                items: const [
                  DropdownMenuItem(
                    value: BodyConditionChoice.gainMuscle,
                    child: Text('Ingin menambah berat badan/massa otot'),
                  ),
                  DropdownMenuItem(
                    value: BodyConditionChoice.maintain,
                    child: Text('Merasa sudah sesuai'),
                  ),
                  DropdownMenuItem(
                    value: BodyConditionChoice.reduceFat,
                    child: Text('Ingin mengurangi lemak tubuh'),
                  ),
                  DropdownMenuItem(
                    value: null,
                    child: Text('Lewati (default pemeliharaan)'),
                  ),
                ],
                onChanged: (v) => setModalState(() => selectedChoice = v),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: weightCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                          labelText: 'Berat (kg, opsional)'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: heightCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                          labelText: 'Tinggi (cm, opsional)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: workoutMode,
                decoration: const InputDecoration(labelText: 'Lokasi latihan'),
                items: const [
                  DropdownMenuItem(value: 'home', child: Text('Rumah')),
                  DropdownMenuItem(value: 'gym', child: Text('Gym')),
                ],
                onChanged: (v) =>
                    setModalState(() => workoutMode = v ?? 'home'),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: () async {
                  final sex = BiologicalSex.values.firstWhere(
                    (e) => e.name == profile.biologicalSex,
                    orElse: () => BiologicalSex.male,
                  );
                  final act = ActivityLevel.values.firstWhere(
                    (e) => e.name == profile.activityLevel,
                    orElse: () => ActivityLevel.light,
                  );
                  final allergies = (jsonDecode(profile.allergiesJson) as List)
                      .map((e) => '$e')
                      .toList();
                  final flags = (jsonDecode(profile.medicalFlagsJson) as List)
                      .map((e) => '$e')
                      .toList();
                  await ref
                      .read(profileRepositoryProvider)
                      .saveProfileAndRecalculate(
                        name: profile.name,
                        age: profile.age,
                        sex: sex,
                        activityLevel: act,
                        bodyConditionChoice: selectedChoice,
                        weightKg: double.tryParse(
                            weightCtrl.text.trim().replaceAll(',', '.')),
                        heightCm: double.tryParse(
                            heightCtrl.text.trim().replaceAll(',', '.')),
                        calorieHiddenMode: profile.calorieHiddenMode,
                        allergies: allergies,
                        medicalFlags: flags,
                        preferredWorkoutMode: workoutMode,
                        workdayMode: profile.workdayMode,
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Simpan Perubahan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
