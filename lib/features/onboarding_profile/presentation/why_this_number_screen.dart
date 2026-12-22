import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../../nutrition/domain/nutrition_calculator_service.dart';
import '../data/profile_repository.dart';

class WhyThisNumberScreen extends ConsumerWidget {
  const WhyThisNumberScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(activeProfileProvider);
    final targetAsync = ref.watch(latestTargetProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mengapa Angka Ini?')),
      body: profileAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, _) => ErrorStateView(message: 'Gagal memuat data: $e'),
        data: (profile) {
          if (profile == null) {
            return const EmptyStateView(
              icon: Icons.info_outline,
              title: 'Profil belum diisi',
              subtitle:
                  'Lengkapi profil terlebih dahulu untuk melihat penjelasan perhitungan.',
            );
          }

          final sex = BiologicalSex.values.firstWhere(
            (e) => e.name == profile.biologicalSex,
            orElse: () => BiologicalSex.male,
          );
          final act = ActivityLevel.values.firstWhere(
            (e) => e.name == profile.activityLevel,
            orElse: () => ActivityLevel.light,
          );
          final goal = GoalType.values.firstWhere(
            (e) => e.name == profile.goalType,
            orElse: () => GoalType.maintenance,
          );
          final bodyChoice = profile.bodyConditionChoice == null
              ? null
              : BodyConditionChoice.values.firstWhere(
                  (e) => e.name == profile.bodyConditionChoice,
                  orElse: () => BodyConditionChoice.maintain,
                );
          final flags = (jsonDecode(profile.medicalFlagsJson) as List)
              .map((e) => e.toString())
              .toList();

          final calc = ref.read(nutritionCalculatorProvider).calculate(
                NutritionCalculationInput(
                  age: profile.age,
                  sex: sex,
                  activityLevel: act,
                  bodyConditionChoice: bodyChoice,
                  goalType: goal,
                  weightKg: profile.weightKgX10 != null
                      ? profile.weightKgX10! / 10.0
                      : null,
                  heightCm: profile.heightCmX10 != null
                      ? profile.heightCmX10! / 10.0
                      : null,
                  medicalFlags: flags,
                ),
              );

          final target = targetAsync.valueOrNull;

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
                          const Icon(Icons.calculate_outlined,
                              color: AppTokens.primary),
                          const SizedBox(width: 8),
                          Text(
                            'Versi Formula ${calc.formulaVersion}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(calc.explanationSummary),
                      if (target != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Dihitung pada: ${IdFormatters.displayDate(target.createdAt)} ${IdFormatters.time(target.createdAt)}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppTokens.textSecondary),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (calc.safetyWarnings.isNotEmpty)
                Card(
                  color: AppTokens.warningBg,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Catatan Pengaman Kesehatan',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTokens.warning,
                          ),
                        ),
                        const SizedBox(height: 6),
                        for (final w in calc.safetyWarnings)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text('• $w'),
                          ),
                      ],
                    ),
                  ),
                ),
              if (calc.bmiAlignmentNote != null) ...[
                const SizedBox(height: 12),
                Card(
                  color: AppTokens.infoBg,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    child: Text(calc.bmiAlignmentNote!),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rincian Estimasi',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const Divider(),
                      _row(
                        'Sumber target',
                        target?.targetSource == 'user_entered'
                            ? 'Target sendiri (${target?.scope == 'today_only' ? 'hari ini saja' : 'berlaku seterusnya'})'
                            : 'Otomatis (dihitung aplikasi)',
                      ),
                      if (target?.targetSource == 'user_entered') ...[
                        _row(
                          'Target aktif (Target sendiri)',
                          '${IdFormatters.integer(target?.targetKcal ?? 0)} kkal · P ${target?.proteinG ?? '-'} g · K ${target?.carbsG ?? '-'} g${target?.carbsAutoFromRemainder == true ? ' (sisa)' : ''} · L ${target?.fatG ?? '-'} g${target?.fatAutoFromRemainder == true ? ' (sisa)' : ''}',
                        ),
                      ],
                      _row(
                          'Mode Kalkulasi',
                          calc.isPortionOnlyMode
                              ? 'Tanpa Angka Kalori (Berbasis Porsi)'
                              : 'Target Terukur'),
                      _row(
                          'BMI Skrining',
                          calc.bmi != null
                              ? '${calc.bmi} (${calc.bmiCategory})'
                              : 'Belum diisi'),
                      _row(
                          'BMR (Mifflin-St Jeor)',
                          calc.bmrKcal != null
                              ? '${IdFormatters.integer(calc.bmrKcal!)} kkal/hari'
                              : 'Tidak dihitung'),
                      _row('Faktor Aktivitas',
                          '${calc.activityFactor}x (estimasi)'),
                      _row(
                          'TDEE Estimasi',
                          calc.tdeeKcal != null
                              ? '${IdFormatters.integer(calc.tdeeKcal!)} kkal/hari'
                              : 'Tidak dihitung'),
                      _row(
                          'Target Kalori',
                          calc.targetKcal != null
                              ? '${IdFormatters.integer(calc.targetKcal!)} kkal/hari'
                              : 'Mode porsi'),
                      _row(
                          'Protein / Lemak / Karbo',
                          calc.proteinG != null
                              ? '${calc.proteinG}g / ${calc.fatG}g / ${calc.carbsG}g'
                              : 'Berbasis porsi protein di tiap makan'),
                      _row(
                          'Target Serat',
                          calc.fiberG != null
                              ? '${calc.fiberG} g/hari'
                              : 'Sayur & buah tiap makan'),
                      _row('Target Hidrasi',
                          '${IdFormatters.integer(calc.hydrationMl)} ml/hari'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(AppTokens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sumber & Asumsi',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 6),
                      Text(
                          '• BMR: Persamaan Mifflin-St Jeor (1990), bersifat estimasi populasi.'),
                      Text(
                          '• Protein latihan kekuatan: acuan ISSN 1,4–2,0 g/kg berat badan.'),
                      Text(
                          '• Batas keras minimum aman: 1.500 kkal (L) / 1.200 kkal (P).'),
                      Text(
                          '• Hidrasi: 35 ml/kg + penyesuaian aktivitas harian.'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(label,
                style: const TextStyle(color: AppTokens.textSecondary)),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
