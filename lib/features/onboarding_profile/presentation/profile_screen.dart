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
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            StatusPill(
                              label: target.targetSource == 'user_entered'
                                  ? 'Target sendiri (${target.scope == 'today_only' ? 'hari ini' : 'berkelanjutan'})'
                                  : 'Otomatis',
                              backgroundColor:
                                  target.targetSource == 'user_entered'
                                      ? AppTokens.dataHueTint
                                      : AppTokens.raised,
                              textColor: target.targetSource == 'user_entered'
                                  ? AppTokens.dataHue
                                  : AppTokens.textPrimary,
                            ),
                            TextButton(
                              onPressed: () =>
                                  _showCustomTargetDialog(context, ref),
                              child: const Text('Atur target sendiri'),
                            ),
                            if (target.targetSource == 'user_entered')
                              TextButton(
                                onPressed: () async {
                                  await ref
                                      .read(profileRepositoryProvider)
                                      .revertToAutoTarget();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Kembali ke target otomatis.')),
                                    );
                                  }
                                },
                                child: const Text('Kembali ke otomatis'),
                              ),
                          ],
                        ),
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

  void _showCustomTargetDialog(BuildContext context, WidgetRef ref) {
    final kcalCtrl = TextEditingController();
    final protCtrl = TextEditingController();
    final carbCtrl = TextEditingController();
    final fatCtrl = TextEditingController();
    String scope = 'ongoing';
    String? errorOrWarning;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Target kalori & protein sendiri'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Berfungsi tanpa berat/tinggi. Jika karbo/lemak dikosongkan, akan dihitung dari sisa energi (4/4/9).',
                  style: TextStyle(
                      fontSize: AppTokens.fsSmall,
                      color: AppTokens.textSecondary),
                ),
                const SizedBox(height: 12),
                LabeledField(
                  label: 'Kalori target (kkal/hari) *',
                  child: TextField(
                    controller: kcalCtrl,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(height: 10),
                LabeledField(
                  label: 'Protein target (g/hari) *',
                  child: TextField(
                    controller: protCtrl,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: LabeledField(
                        label: 'Karbo (g, opsional)',
                        child: TextField(
                          controller: carbCtrl,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: LabeledField(
                        label: 'Lemak (g, opsional)',
                        child: TextField(
                          controller: fatCtrl,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LabeledField(
                  label: 'Berlaku untuk',
                  child: DropdownButtonFormField<String>(
                    value: scope,
                    items: const [
                      DropdownMenuItem(
                          value: 'ongoing', child: Text('Berlaku seterusnya')),
                      DropdownMenuItem(
                          value: 'today_only', child: Text('Hari ini saja')),
                    ],
                    onChanged: (v) =>
                        setModalState(() => scope = v ?? 'ongoing'),
                  ),
                ),
                if (errorOrWarning != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    errorOrWarning!,
                    style: const TextStyle(
                      fontSize: AppTokens.fsSmall,
                      color: AppTokens.warning,
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                final k = int.tryParse(kcalCtrl.text.trim());
                final p = int.tryParse(protCtrl.text.trim());
                final c = carbCtrl.text.trim().isEmpty
                    ? null
                    : int.tryParse(carbCtrl.text.trim());
                final f = fatCtrl.text.trim().isEmpty
                    ? null
                    : int.tryParse(fatCtrl.text.trim());
                if (k == null || p == null) {
                  setModalState(() => errorOrWarning =
                      'Kalori dan protein wajib berupa angka bulat.');
                  return;
                }
                final res =
                    await ref.read(profileRepositoryProvider).saveCustomTarget(
                          targetKcal: k,
                          proteinG: p,
                          carbsG: c,
                          fatG: f,
                          scope: scope,
                          dateKey: IdFormatters.dateKey(DateTime.now()),
                        );
                if (!res.isValid) {
                  setModalState(() => errorOrWarning = res.errorMessage);
                  return;
                }
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  if (res.warnings.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(res.warnings.join(' '))),
                    );
                  }
                }
              },
              child: const Text('Simpan target'),
            ),
          ],
        ),
      ),
    );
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
