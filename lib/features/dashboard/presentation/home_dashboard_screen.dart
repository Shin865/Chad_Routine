import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_visuals.dart';
import '../../../core/widgets/state_views.dart';
import '../../nutrition/data/food_repository.dart';
import '../../nutrition/data/meal_planner_repository.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../../routine/data/routine_notification_scheduler.dart';
import '../../routine/data/routine_repository.dart';
import '../../routine/presentation/skip_reason_sheet.dart';
import '../../wellness/data/wellness_repository.dart';
import '../../workout/data/workout_repository.dart';
import '../../workout/domain/sport_options_service.dart';

class HomeDashboardScreen extends ConsumerStatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  ConsumerState<HomeDashboardScreen> createState() =>
      _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends ConsumerState<HomeDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final profile =
          await ref.read(profileRepositoryProvider).getActiveProfile();
      if (!mounted) return;
      final dateKey = IdFormatters.dateKey(DateTime.now());
      await ref.read(routineRepositoryProvider).ensureDefaultRoutineForDate(
            dateKey,
            profile?.workdayMode ?? 'normal',
          );
      if (!mounted) return;
      final routines = await ref
          .read(routineRepositoryProvider)
          .watchRoutinesForDate(dateKey)
          .first;
      if (!mounted) return;
      await ref
          .read(routineNotificationSchedulerProvider)
          .syncRollingWindow(routines);
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final dateKey = IdFormatters.dateKey(today);
    final profileAsync = ref.watch(activeProfileProvider);
    final targetAsync = ref.watch(latestTargetProvider);
    final diaryAsync = ref.watch(dailyDiaryEntriesProvider(dateKey));
    final summaryAsync = ref.watch(dailyNutritionSummaryProvider(dateKey));
    final hydrationAsync = ref.watch(dailyHydrationProvider(dateKey));
    final routinesAsync = ref.watch(dailyRoutinesProvider(dateKey));
    final mealPlanAsync = ref.watch(dailyMealPlanProvider(dateKey));
    final workoutHistoryAsync = ref.watch(completedWorkoutHistoryProvider);
    final bodyAsync = ref.watch(bodyMeasurementsProvider);
    final weekSessions =
        ref.watch(thisWeekWorkoutSessionsProvider).valueOrNull ?? [];
    final weeklyWho = SportOptionsService.calculateWeeklyProgress(weekSessions);
    final profileName = profileAsync.valueOrNull?.name.trim() ?? '';
    final avatarInitial = profileName.isNotEmpty ? profileName[0] : 'C';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppTokens.spaceLg,
        title: const Row(
          children: [
            ProductMark(),
            SizedBox(width: AppTokens.spaceSm),
            Expanded(
              child: Text(
                'ChadRoutine',
                style: TextStyle(
                  fontSize: AppTokens.fsSection,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            icon: const Icon(AppIcons.bell),
            onPressed: () => _showNotificationsSheet(context),
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppTokens.spaceMd),
            child: Semantics(
              button: true,
              label: 'Buka profil dan pengaturan',
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => context.push('/profile'),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTokens.raised,
                  child: Text(
                    avatarInitial,
                    style: const TextStyle(
                      fontSize: AppTokens.fsSmall,
                      fontWeight: FontWeight.w600,
                      color: AppTokens.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, _) => Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: ErrorStateView(
            message: 'Gagal memuat profil harian.',
            onRetry: () => ref.invalidate(activeProfileProvider),
          ),
        ),
        data: (profile) {
          if (profile == null) {
            return Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: EmptyStateView(
                title: 'Profil belum diisi',
                subtitle:
                    'Lengkapi data dasar untuk menghitung target harian Anda.',
                action: FilledButton(
                  onPressed: () => context.go('/onboarding'),
                  child: const Text('Mulai isi profil'),
                ),
              ),
            );
          }

          final target = targetAsync.valueOrNull;
          final entries = diaryAsync.valueOrNull ?? [];
          final summary = summaryAsync.valueOrNull ??
              FoodRepository.aggregateEntries(dateKey, entries);
          final hydrationMl =
              (hydrationAsync.valueOrNull ?? const <HydrationLog>[])
                  .fold<int>(0, (int s, HydrationLog h) => s + h.amountMl);
          final routines = routinesAsync.valueOrNull ?? [];
          final mealPlans = mealPlanAsync.valueOrNull ?? [];
          final completedRoutines =
              routines.where((r) => r.status == 'completed').toList();
          final pendingRoutines = routines
              .where((r) => r.status != 'completed' && r.status != 'skipped')
              .toList();
          final completedWorkoutsList = workoutHistoryAsync.valueOrNull ?? [];
          final completedWorkoutsToday =
              completedWorkoutsList.where((w) => w.dateKey == dateKey).length;
          final latestWorkout = completedWorkoutsList.isNotEmpty
              ? completedWorkoutsList.first
              : null;
          final bodyItems = bodyAsync.valueOrNull ?? const <BodyMeasurement>[];
          final weightItems = bodyItems
              .where((b) => b.weightKgX10 != null && b.weightKgX10! > 0)
              .toList();
          final latestWeightKg = weightItems.isNotEmpty
              ? weightItems.last.weightKgX10! / 10.0
              : null;
          final avgWeightKg =
              WellnessRepository.computeMovingAverageWeightKg(bodyItems);
          final routinePct = routines.isNotEmpty
              ? ((completedRoutines.length / routines.length) * 100).round()
              : 0;

          final modeInfo = RoutineRepository.infoFor(profile.workdayMode);
          final calorieHidden =
              profile.calorieHiddenMode || (target?.isPortionOnlyMode ?? true);
          final targetKcal = target?.targetKcal;
          final targetProt = target?.proteinG;
          final remProt =
              targetProt != null ? targetProt - summary.proteinG : null;

          // Satu temuan utama di bawah judul
          final String findingText;
          if (!summary.hasAnyLog) {
            findingText =
                'Belum ada catatan makan hari ini · ${pendingRoutines.length} rutinitas menunggu';
          } else if (remProt != null && remProt > 0) {
            findingText =
                'Protein masih kurang $remProt g · ${pendingRoutines.length} rutinitas tersisa';
          } else if (completedWorkoutsToday == 0) {
            findingText =
                'Latihan terjadwal hari ini belum dimulai · ${pendingRoutines.length} rutinitas tersisa';
          } else {
            findingText =
                '${completedRoutines.length} dari ${routines.length} rutinitas selesai hari ini';
          }

          final int hydrationTarget = target?.hydrationMl ?? 2000;
          final double mainProgressRatio = (!calorieHidden &&
                  targetKcal != null &&
                  targetKcal > 0)
              ? (summary.totalKcal / targetKcal).clamp(0.0, 1.0)
              : (routines.isNotEmpty
                  ? (completedRoutines.length / routines.length).clamp(0.0, 1.0)
                  : 0.0);

          return ListView(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            children: [
              // H1 ringkas (kata benda) + satu baris temuan + aksi 1-tap
              const Text(
                'Hari ini',
                style: TextStyle(
                  fontSize: AppTokens.fsTitle,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textPrimary,
                ),
              ),
              const SizedBox(height: AppTokens.spaceXs),
              Text(
                findingText,
                style: const TextStyle(
                  fontSize: AppTokens.fsBody,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () => context.go('/nutrition'),
                      child: const Text('Catat makan'),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.go('/workout'),
                      child: const Text('Mulai latihan'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),

              // REFERENSI GELAP-LIME: Progres hari ini (cincin tipis %) + Berat + Latihan terakhir
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      onTap: () => context.go('/routines'),
                      child: Container(
                        padding: const EdgeInsets.all(AppTokens.spaceMd),
                        decoration: BoxDecoration(
                          color: AppTokens.surface,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusMd),
                          border: Border.all(color: AppTokens.border),
                        ),
                        child: Column(
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Progres hari ini',
                                style: TextStyle(
                                  fontSize: AppTokens.fsSmall,
                                  color: AppTokens.textSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            AppRing(
                              size: 86,
                              strokeWidth: 5,
                              centerValue: '$routinePct%',
                              centerLabel:
                                  '${completedRoutines.length}/${routines.length}',
                              semanticLabel:
                                  'Progres rutinitas $routinePct persen, ${completedRoutines.length} dari ${routines.length} selesai',
                              segments: [
                                RingSegment(
                                  label: 'Rutinitas',
                                  ratio: routines.isNotEmpty
                                      ? (completedRoutines.length /
                                              routines.length)
                                          .clamp(0.0, 1.0)
                                      : 0.0,
                                  color: AppTokens.dataHue,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              IdFormatters.shortDate(today),
                              style: const TextStyle(
                                fontSize: AppTokens.fsMin,
                                color: AppTokens.textFaint,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: Column(
                      children: [
                        InkWell(
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusMd),
                          onTap: () => context.go('/progress'),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(AppTokens.spaceMd),
                            decoration: BoxDecoration(
                              color: AppTokens.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.radiusMd),
                              border: Border.all(color: AppTokens.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Berat badan',
                                  style: TextStyle(
                                    fontSize: AppTokens.fsSmall,
                                    color: AppTokens.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  latestWeightKg != null
                                      ? '${latestWeightKg.toStringAsFixed(1)} kg'
                                      : '-',
                                  style: AppTheme.tabularNumberStyle.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: AppTokens.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  (latestWeightKg != null &&
                                          avgWeightKg != null)
                                      ? 'Rata-rata ${avgWeightKg.toStringAsFixed(1)} kg'
                                      : 'Belum ada tren',
                                  style: const TextStyle(
                                    fontSize: AppTokens.fsMin,
                                    color: AppTokens.textFaint,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppTokens.spaceSm),
                        InkWell(
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusMd),
                          onTap: () => context.go('/workout'),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(AppTokens.spaceMd),
                            decoration: BoxDecoration(
                              color: AppTokens.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.radiusMd),
                              border: Border.all(color: AppTokens.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Latihan terakhir',
                                  style: TextStyle(
                                    fontSize: AppTokens.fsSmall,
                                    color: AppTokens.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  latestWorkout != null
                                      ? latestWorkout.programType
                                          .replaceAll('_', ' ')
                                      : '-',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: AppTokens.fsBody,
                                    fontWeight: FontWeight.w600,
                                    color: AppTokens.textPrimary,
                                  ),
                                ),
                                Text(
                                  latestWorkout != null
                                      ? '${latestWorkout.dateKey} · ${latestWorkout.durationMinutes} mnt'
                                      : 'Belum tercatat',
                                  style: const TextStyle(
                                    fontSize: AppTokens.fsMin,
                                    color: AppTokens.textFaint,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),

              // KARTU UTAMA: Sisa kalori + Protein & Porsi tercatat
              Container(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                decoration: BoxDecoration(
                  color: AppTokens.surface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  border: Border.all(color: AppTokens.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      calorieHidden
                          ? 'Porsi tercatat hari ini'
                          : 'Sisa kalori hari ini',
                      style: const TextStyle(
                        fontSize: AppTokens.fsSmall,
                        color: AppTokens.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          calorieHidden
                              ? '${summary.portionCount}'
                              : (targetKcal != null
                                  ? IdFormatters.integer(
                                      targetKcal - summary.totalKcal)
                                  : '-'),
                          style: AppTheme.tabularNumberStyle.copyWith(
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: AppTokens.dataHue,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          calorieHidden
                              ? 'porsi'
                              : (targetKcal != null
                                  ? 'kkal (dari ${IdFormatters.integer(targetKcal)})'
                                  : 'kkal (target belum diset)'),
                          style: const TextStyle(
                            fontSize: AppTokens.fsSmall,
                            color: AppTokens.textFaint,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    const Divider(height: 1, color: AppTokens.rule),
                    const SizedBox(height: AppTokens.spaceMd),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Protein',
                                style: TextStyle(
                                  fontSize: AppTokens.fsSmall,
                                  color: AppTokens.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${summary.proteinG} / ${targetProt != null ? '$targetProt g' : '- g'}',
                                style: AppTheme.tabularNumberStyle.copyWith(
                                  fontSize: AppTokens.fsSection,
                                  fontWeight: FontWeight.w600,
                                  color: AppTokens.textPrimary,
                                ),
                              ),
                              if (summary.unknownProteinLabel != null)
                                Text(
                                  summary.unknownProteinLabel!,
                                  style: const TextStyle(
                                    fontSize: AppTokens.fsMin,
                                    color: AppTokens.textFaint,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Porsi tercatat',
                                style: TextStyle(
                                  fontSize: AppTokens.fsSmall,
                                  color: AppTokens.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${summary.portionCount} porsi',
                                style: AppTheme.tabularNumberStyle.copyWith(
                                  fontSize: AppTokens.fsSection,
                                  fontWeight: FontWeight.w600,
                                  color: AppTokens.textPrimary,
                                ),
                              ),
                              Text(
                                target?.targetSource == 'user_entered'
                                    ? 'Target sendiri'
                                    : 'Target otomatis',
                                style: const TextStyle(
                                  fontSize: AppTokens.fsMin,
                                  color: AppTokens.textFaint,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),

              // GRID PINTASAN 2 BARIS × 3 KOLOM (ikon outline abu, tanpa kotak berwarna)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  color: AppTokens.surface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  border: Border.all(color: AppTokens.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _shortcutItem(
                            AppIcons.routine,
                            'Rutinitas',
                            () => _showWorkdayModeSheet(
                                context, profile.workdayMode)),
                        _shortcutItem(AppIcons.hydration, 'Hidrasi',
                            () => _showQuickHydrationSheet(context, dateKey)),
                        _shortcutItem(AppIcons.sleep, 'Tidur',
                            () => context.go('/progress')),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _shortcutItem(AppIcons.progress, 'Progres',
                            () => context.go('/progress')),
                        _shortcutItem(AppIcons.workout, 'Latihan',
                            () => context.go('/workout')),
                        _shortcutItem(AppIcons.mealPlan, 'Rencana',
                            () => context.push('/meal-planner')),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),

              // KARTU "RINGKASAN HARI INI" (bar kalori, protein, air)
              Container(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                decoration: BoxDecoration(
                  color: AppTokens.surface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  border: Border.all(color: AppTokens.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ringkasan hari ini',
                      style: TextStyle(
                        fontSize: AppTokens.fsSection,
                        fontWeight: FontWeight.w600,
                        color: AppTokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppRing(
                          size: 92,
                          strokeWidth: 5,
                          centerValue:
                              '${completedRoutines.length}/${routines.length}',
                          centerLabel: 'selesai',
                          semanticLabel:
                              'Rutinitas selesai ${completedRoutines.length} dari ${routines.length}. Kalori ${(mainProgressRatio * 100).round()} persen.',
                          segments: [
                            RingSegment(
                              label: 'Kalori',
                              ratio: mainProgressRatio,
                              color: AppTokens.dataHue,
                            ),
                            RingSegment(
                              label: 'Protein',
                              ratio: (targetProt != null && targetProt > 0)
                                  ? (summary.proteinG / targetProt)
                                      .clamp(0.0, 1.0)
                                  : 0.0,
                              color: AppTokens.textPrimary,
                            ),
                            RingSegment(
                              label: 'Air',
                              ratio: hydrationTarget > 0
                                  ? (hydrationMl / hydrationTarget)
                                      .clamp(0.0, 1.0)
                                  : 0.0,
                              color: AppTokens.positive,
                            ),
                          ],
                        ),
                        const SizedBox(width: AppTokens.spaceLg),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (!calorieHidden) ...[
                                AppProgressBar(
                                  label: 'Kalori',
                                  valueLabel: targetKcal != null
                                      ? '${IdFormatters.integer(summary.totalKcal)} / ${IdFormatters.integer(targetKcal)}'
                                      : IdFormatters.integer(summary.totalKcal),
                                  ratio: mainProgressRatio,
                                  color: AppTokens.dataHue,
                                ),
                                const SizedBox(height: 8),
                              ],
                              AppProgressBar(
                                label: 'Protein',
                                valueLabel: targetProt != null
                                    ? '${summary.proteinG} / $targetProt g'
                                    : '${summary.proteinG} g',
                                ratio: (targetProt != null && targetProt > 0)
                                    ? (summary.proteinG / targetProt)
                                        .clamp(0.0, 1.0)
                                    : 0.0,
                                color: AppTokens.textPrimary,
                              ),
                              const SizedBox(height: 8),
                              AppProgressBar(
                                label: 'Air',
                                valueLabel:
                                    '${IdFormatters.integer(hydrationMl)} / ${IdFormatters.integer(hydrationTarget)} ml',
                                ratio: hydrationTarget > 0
                                    ? (hydrationMl / hydrationTarget)
                                        .clamp(0.0, 1.0)
                                    : 0.0,
                                color: AppTokens.positive,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'WHO: ${weeklyWho.cardioMinutesThisWeek}/${weeklyWho.cardioTargetMin} mnt · ${weeklyWho.strengthDaysThisWeek}/${weeklyWho.strengthTargetDays} hr kekuatan',
                      style: const TextStyle(
                        fontSize: AppTokens.fsMin,
                        color: AppTokens.textFaint,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),

              // ELEMEN KHAS PRODUK: "Garis Hari" (Daily Timeline Strip)
              _GarisHariStrip(routines: routines),
              const SizedBox(height: AppTokens.spaceLg),

              // Mode Kerja Hari Ini (ringkas, 1 tap ubah)
              Container(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                decoration: BoxDecoration(
                  color: AppTokens.surface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  border: Border.all(color: AppTokens.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mode hari ini: ${modeInfo.label}',
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: AppTokens.fsBody),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            modeInfo.tip,
                            style: const TextStyle(
                                fontSize: AppTokens.fsSmall,
                                color: AppTokens.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          _showWorkdayModeSheet(context, profile.workdayMode),
                      child: const Text('Ubah mode'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),

              // Header Rutinitas Harian + Aksi Tambah & Simpan Template
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rutinitas hari ini (${completedRoutines.length}/${routines.length})',
                    style: const TextStyle(
                      fontSize: AppTokens.fsSection,
                      fontWeight: FontWeight.w600,
                      color: AppTokens.textPrimary,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () => _showAddCustomRoutineDialog(
                            context, dateKey, profile.workdayMode),
                        child: const Text('Tambah'),
                      ),
                      TextButton(
                        onPressed: routines.isEmpty
                            ? null
                            : () async {
                                await ref
                                    .read(routineRepositoryProvider)
                                    .saveTemplateForMode(
                                        profile.workdayMode, routines);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Template mode "${modeInfo.label}" disimpan.')),
                                  );
                                }
                              },
                        child: const Text('Simpan template'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceSm),

              if (routines.isEmpty)
                const EmptyStateView(
                  title: 'Rutinitas hari ini kosong',
                  subtitle:
                      'Tambahkan kegiatan pertama untuk menyusun jadwal harian Anda.',
                )
              else
                Container(
                  decoration: BoxDecoration(
                    color: AppTokens.surface,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Column(
                    children: routines.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final r = entry.value;
                      final matchingMeal = r.category == 'meal'
                          ? mealPlans
                              .where((m) => _mealSlotMatchesRoutine(
                                  m.entry.mealSlot, r.title))
                              .firstOrNull
                          : null;

                      return Column(
                        children: [
                          if (idx > 0)
                            const Divider(height: 1, color: AppTokens.rule),
                          Dismissible(
                            key: ValueKey('routine_${r.id}'),
                            background: Container(
                              color: AppTokens.successBg,
                              alignment: Alignment.centerLeft,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: const Text('Selesai',
                                  style: TextStyle(
                                      color: AppTokens.successInk,
                                      fontWeight: FontWeight.w600)),
                            ),
                            secondaryBackground: Container(
                              color: AppTokens.warningBg,
                              alignment: Alignment.centerRight,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: const Text('Lewati',
                                  style: TextStyle(
                                      color: AppTokens.warning,
                                      fontWeight: FontWeight.w600)),
                            ),
                            confirmDismiss: (direction) async {
                              if (direction == DismissDirection.startToEnd) {
                                HapticFeedback.lightImpact();
                                await ref
                                    .read(routineRepositoryProvider)
                                    .updateStatus(r.id, 'completed');
                                return false;
                              } else {
                                final outcome = await showSkipReasonBottomSheet(
                                  context: context,
                                  ref: ref,
                                  dateKey: dateKey,
                                  targetKind: 'routine',
                                  itemTitle: r.title,
                                  routineId: r.id,
                                );
                                if (outcome != null && context.mounted) {
                                  if (outcome.followUp == 'swap') {
                                    _showSwapRoutineSheet(
                                        context, r, profile.workdayMode);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(outcome.advice.advice)),
                                    );
                                  }
                                }
                                return false;
                              }
                            },
                            child: _RoutineRow(
                              routine: r,
                              matchingMeal: matchingMeal,
                              onComplete: () async {
                                HapticFeedback.lightImpact();
                                if (matchingMeal != null &&
                                    !matchingMeal.entry.isCompleted) {
                                  await _confirmMealFromRoutine(
                                      context, matchingMeal, r.id);
                                } else {
                                  await ref
                                      .read(routineRepositoryProvider)
                                      .updateStatus(r.id, 'completed');
                                }
                              },
                              onPartial: () => ref
                                  .read(routineRepositoryProvider)
                                  .updateStatus(r.id, 'partial'),
                              onSwap: () => _showSwapRoutineSheet(
                                  context, r, profile.workdayMode),
                              onSwapMeal: matchingMeal == null
                                  ? null
                                  : () => _showSwapMealSheet(
                                      context, matchingMeal, profile),
                              onSkip: () async {
                                final outcome = await showSkipReasonBottomSheet(
                                  context: context,
                                  ref: ref,
                                  dateKey: dateKey,
                                  targetKind:
                                      r.category == 'meal' ? 'meal' : 'routine',
                                  itemTitle: r.title,
                                  routineId: r.id,
                                );
                                if (outcome != null && context.mounted) {
                                  if (outcome.followUp == 'swap') {
                                    if (matchingMeal != null) {
                                      _showSwapMealSheet(
                                          context, matchingMeal, profile);
                                    } else {
                                      _showSwapRoutineSheet(
                                          context, r, profile.workdayMode);
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(outcome.advice.advice)),
                                    );
                                  }
                                }
                              },
                              onEdit: () => _showEditRoutineDialog(context, r),
                              onDelete: () => _confirmDeleteRoutine(context, r),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              const SizedBox(height: AppTokens.spaceLg),
            ],
          );
        },
      ),
    );
  }

  Widget _shortcutItem(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusControl),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: AppTokens.textSecondary),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: AppTokens.fsSmall,
                  fontWeight: FontWeight.w500,
                  color: AppTokens.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showQuickHydrationSheet(BuildContext context, String dateKey) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tambah hidrasi cepat',
                style: TextStyle(
                  fontSize: AppTokens.fsSection,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        HapticFeedback.lightImpact();
                        await ref
                            .read(wellnessRepositoryProvider)
                            .addHydration(dateKey, 250);
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      child: const Text('+250 ml'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        HapticFeedback.lightImpact();
                        await ref
                            .read(wellnessRepositoryProvider)
                            .addHydration(dateKey, 600);
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      child: const Text('+600 ml'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotificationsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final notifsAsync = ref.watch(inAppNotificationsProvider);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Pengingat terjadwal',
                        style: TextStyle(
                          fontSize: AppTokens.fsSection,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          context.push('/settings');
                        },
                        child: const Text('Atur'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  notifsAsync.when(
                    loading: () => const LoadingStateView(),
                    error: (e, _) => ErrorStateView(
                      message: 'Gagal memuat pengingat.',
                      onRetry: () => ref.invalidate(inAppNotificationsProvider),
                    ),
                    data: (items) {
                      if (items.isEmpty) {
                        return const EmptyStateView(
                          title: 'Belum ada pengingat aktif',
                          subtitle:
                              'Rutinitas berstatus terjadwal akan otomatis dijadwalkan 5 menit sebelumnya.',
                        );
                      }
                      return Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const Divider(height: 1, color: AppTokens.rule),
                          itemBuilder: (_, i) {
                            final n = items[i];
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(n.title,
                                  style: const TextStyle(
                                      fontSize: AppTokens.fsBody,
                                      fontWeight: FontWeight.w500)),
                              subtitle: Text(
                                '${IdFormatters.shortDate(n.scheduledAt)} ${IdFormatters.time(n.scheduledAt)} · ${n.body}',
                                style: const TextStyle(
                                    fontSize: AppTokens.fsSmall,
                                    color: AppTokens.textSecondary),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _mealSlotMatchesRoutine(String slot, String title) {
    final t = title.toLowerCase();
    if (slot == 'sarapan' && (t.contains('sarapan') || t.contains('sahur'))) {
      return true;
    }
    if (slot == 'makan_siang' && t.contains('siang')) return true;
    if (slot == 'makan_malam' &&
        (t.contains('makan malam') ||
            t.contains('malam') ||
            t.contains('berbuka'))) {
      return true;
    }
    return false;
  }

  Future<void> _confirmMealFromRoutine(
    BuildContext context,
    MealPlanItemView item,
    int routineId,
  ) async {
    final gramsCtrl = TextEditingController(text: '${item.entry.grams}');
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Konfirmasi porsi: ${item.food.name}'),
        content: LabeledField(
          label: 'Gram yang benar-benar dikonsumsi',
          child: TextField(
            controller: gramsCtrl,
            keyboardType: TextInputType.number,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final g = int.tryParse(gramsCtrl.text.trim()) ?? item.entry.grams;
              await ref
                  .read(mealPlannerRepositoryProvider)
                  .confirmAndLogMealPlanItem(
                    item: item,
                    confirmedGrams: g > 0 ? g : item.entry.grams,
                    foodRepo: ref.read(foodRepositoryProvider),
                  );
              await ref
                  .read(routineRepositoryProvider)
                  .updateStatus(routineId, 'completed');
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Catat ke Diary'),
          ),
        ],
      ),
    );
  }

  void _showSwapRoutineSheet(
      BuildContext context, DailyRoutine routine, String workdayMode) {
    final alts =
        RoutineRepository.alternativesFor(routine, workdayMode: workdayMode);
    String reason = 'Menyesuaikan waktu/kondisi hari ini';
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ganti "${routine.title}" dengan:',
                style: const TextStyle(
                    fontSize: AppTokens.fsSection, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...alts.map((alt) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('${alt.title} (${alt.durationMinutes} mnt)',
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text(alt.description,
                        style: const TextStyle(fontSize: AppTokens.fsSmall)),
                    trailing: TextButton(
                      onPressed: () async {
                        await ref.read(routineRepositoryProvider).swapRoutine(
                              original: routine,
                              replacement: alt,
                              reason: reason,
                            );
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      child: const Text('Pilih'),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  void _showSwapMealSheet(BuildContext context, MealPlanItemView mealItem,
      UserProfile profile) async {
    final candidates =
        await ref.read(mealPlannerRepositoryProvider).suggestMenuAlternatives(
              original: mealItem,
              noCookOnly: profile.workdayMode == 'overtime' ||
                  profile.workdayMode == 'limited_time',
            );
    if (!context.mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ganti menu: ${mealItem.food.name}',
                style: const TextStyle(
                    fontSize: AppTokens.fsSection, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                'Pembanding semula: ${mealItem.kcal ?? '-'} kkal · ${mealItem.proteinG ?? '-'} g protein',
                style: const TextStyle(
                    fontSize: AppTokens.fsSmall,
                    color: AppTokens.textSecondary),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: candidates.length,
                  itemBuilder: (_, i) {
                    final c = candidates[i];
                    final dKcal = c.deltaKcalVsOriginal >= 0
                        ? '+${c.deltaKcalVsOriginal}'
                        : '${c.deltaKcalVsOriginal}';
                    final dProt = c.deltaProteinVsOriginal >= 0
                        ? '+${c.deltaProteinVsOriginal}'
                        : '${c.deltaProteinVsOriginal}';
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('${c.food.name} (${c.grams} g)'),
                      subtitle: Text(
                        '${c.kcal} kkal ($dKcal vs semula) · ${c.proteinG} g protein ($dProt g vs semula)'
                        '${c.estimatedCostIdr != null ? ' · ${IdFormatters.idr(c.estimatedCostIdr!)}' : ''}',
                      ),
                      trailing: TextButton(
                        onPressed: () async {
                          await ref
                              .read(mealPlannerRepositoryProvider)
                              .swapMealPlanFood(
                                mealItem.entry,
                                c.food,
                                c.grams,
                                originalFoodName: mealItem.food.name,
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                        },
                        child: const Text('Ganti'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showWorkdayModeSheet(BuildContext context, String currentMode) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => ListView(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        children: [
          const Text('Pilih mode hari ini (tidak mengubah profil permanen)',
              style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          ...RoutineRepository.workdayModes.map((m) => RadioListTile<String>(
                title: Text(m.label),
                subtitle: Text(m.tip,
                    style: const TextStyle(fontSize: AppTokens.fsSmall)),
                value: m.key,
                groupValue: currentMode,
                onChanged: (v) async {
                  if (v != null) {
                    await ref
                        .read(profileRepositoryProvider)
                        .updateWorkdayMode(v);
                    if (ctx.mounted) Navigator.pop(ctx);
                  }
                },
              )),
        ],
      ),
    );
  }

  void _showAddCustomRoutineDialog(
      BuildContext context, String dateKey, String workdayMode) {
    final titleCtrl = TextEditingController();
    final timeCtrl = TextEditingController(text: '16:00');
    final durCtrl = TextEditingController(text: '15');
    final descCtrl = TextEditingController();
    String category = 'move';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Tambah rutinitas kustom'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LabeledField(
                    label: 'Judul kegiatan',
                    child: TextField(controller: titleCtrl)),
                const SizedBox(height: 12),
                LabeledField(
                  label: 'Kategori',
                  child: DropdownButtonFormField<String>(
                    value: category,
                    items: const [
                      DropdownMenuItem(value: 'wake', child: Text('Bangun')),
                      DropdownMenuItem(
                          value: 'hydration', child: Text('Hidrasi')),
                      DropdownMenuItem(value: 'meal', child: Text('Makan')),
                      DropdownMenuItem(
                          value: 'work_activity', child: Text('Kerja')),
                      DropdownMenuItem(value: 'move', child: Text('Gerak')),
                      DropdownMenuItem(
                          value: 'workout', child: Text('Latihan')),
                      DropdownMenuItem(
                          value: 'recovery', child: Text('Recovery')),
                      DropdownMenuItem(value: 'sleep', child: Text('Tidur')),
                    ],
                    onChanged: (v) =>
                        setModalState(() => category = v ?? 'move'),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                        child: LabeledField(
                            label: 'Jam (HH:mm)',
                            child: TextField(controller: timeCtrl))),
                    const SizedBox(width: 8),
                    Expanded(
                        child: LabeledField(
                            label: 'Durasi (mnt)',
                            child: TextField(
                                controller: durCtrl,
                                keyboardType: TextInputType.number))),
                  ],
                ),
                const SizedBox(height: 12),
                LabeledField(
                  label: 'Langkah konkret apa yang dilakukan',
                  child: TextField(controller: descCtrl, maxLines: 2),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                await ref.read(routineRepositoryProvider).addCustomRoutine(
                      dateKey: dateKey,
                      title: titleCtrl.text,
                      category: category,
                      scheduledTime: timeCtrl.text.trim(),
                      durationMinutes: int.tryParse(durCtrl.text.trim()) ?? 15,
                      description: descCtrl.text,
                      workdayMode: workdayMode,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditRoutineDialog(BuildContext context, DailyRoutine r) {
    final titleCtrl = TextEditingController(text: r.title);
    final timeCtrl = TextEditingController(text: r.scheduledTime);
    final durCtrl = TextEditingController(text: '${r.durationMinutes}');
    final descCtrl = TextEditingController(text: r.description);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah rutinitas'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LabeledField(
                  label: 'Judul', child: TextField(controller: titleCtrl)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                      child: LabeledField(
                          label: 'Jam',
                          child: TextField(controller: timeCtrl))),
                  const SizedBox(width: 8),
                  Expanded(
                      child: LabeledField(
                          label: 'Durasi (mnt)',
                          child: TextField(
                              controller: durCtrl,
                              keyboardType: TextInputType.number))),
                ],
              ),
              const SizedBox(height: 12),
              LabeledField(
                  label: 'Deskripsi langkah',
                  child: TextField(controller: descCtrl, maxLines: 2)),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              await ref.read(routineRepositoryProvider).updateRoutineDetails(
                    id: r.id,
                    title: titleCtrl.text,
                    scheduledTime: timeCtrl.text.trim(),
                    durationMinutes:
                        int.tryParse(durCtrl.text.trim()) ?? r.durationMinutes,
                    description: descCtrl.text,
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Perbarui'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteRoutine(BuildContext context, DailyRoutine r) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus rutinitas?'),
        content: Text('Hapus "${r.title}" dari jadwal hari ini?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTokens.negative,
              side: const BorderSide(color: AppTokens.negative),
            ),
            onPressed: () async {
              await ref.read(routineRepositoryProvider).deleteRoutine(r.id);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}

/// Elemen khas aplikasi: "Garis Hari" (24 jam rencana vs realisasi + penanda 'sekarang' 1px).
class _GarisHariStrip extends StatelessWidget {
  final List<DailyRoutine> routines;
  const _GarisHariStrip({required this.routines});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final nowFraction =
        ((now.hour * 60 + now.minute) / (24 * 60)).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(color: AppTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Garis hari',
                style: TextStyle(
                    fontSize: AppTokens.fsBody, fontWeight: FontWeight.w600),
              ),
              Text(
                'Sekarang ${IdFormatters.time(now)}',
                style: AppTheme.tabularNumberStyle.copyWith(
                  fontSize: AppTokens.fsSmall,
                  color: AppTokens.dataHue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              return SizedBox(
                height: 28,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Baseline track 00:00 - 24:00
                    Positioned(
                      top: 12,
                      left: 0,
                      right: 0,
                      child: Container(height: 4, color: AppTokens.raised),
                    ),
                    // Markers per routine
                    for (final r in routines)
                      Positioned(
                        left: (_timeFraction(r.scheduledTime) * (w - 10))
                            .clamp(0.0, w - 10),
                        top: 8,
                        child: Tooltip(
                          message:
                              '${r.scheduledTime} ${r.title} (${r.status})',
                          child: Container(
                            width: 10,
                            height: 12,
                            decoration: BoxDecoration(
                              color: switch (r.status) {
                                'completed' => AppTokens.positive,
                                'skipped' => AppTokens.warning,
                                'rescheduled' => AppTokens.dataHue,
                                _ => AppTokens.surface,
                              },
                              border: Border.all(
                                color: switch (r.status) {
                                  'completed' => AppTokens.positive,
                                  'skipped' => AppTokens.warning,
                                  _ => AppTokens.dataHue,
                                },
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                    // Penanda 'sekarang' 1px
                    Positioned(
                      left: (nowFraction * (w - 2)).clamp(0.0, w - 2),
                      top: 0,
                      bottom: 0,
                      child: Container(width: 1.5, color: AppTokens.dataHue),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('00:00',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin, color: AppTokens.textFaint)),
              Text('06:00',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin, color: AppTokens.textFaint)),
              Text('12:00',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin, color: AppTokens.textFaint)),
              Text('18:00',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin, color: AppTokens.textFaint)),
              Text('24:00',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin, color: AppTokens.textFaint)),
            ],
          ),
        ],
      ),
    );
  }

  double _timeFraction(String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) return 0.5;
    final h = int.tryParse(parts[0]) ?? 12;
    final m = int.tryParse(parts[1]) ?? 0;
    return ((h * 60 + m) / (24 * 60)).clamp(0.0, 1.0);
  }
}

class _RoutineRow extends StatelessWidget {
  final DailyRoutine routine;
  final MealPlanItemView? matchingMeal;
  final VoidCallback onComplete;
  final VoidCallback onPartial;
  final VoidCallback onSwap;
  final VoidCallback? onSwapMeal;
  final VoidCallback onSkip;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _RoutineRow({
    required this.routine,
    this.matchingMeal,
    required this.onComplete,
    required this.onPartial,
    required this.onSwap,
    this.onSwapMeal,
    required this.onSkip,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final pill = switch (routine.status) {
      'completed' => StatusPill.positive('Selesai'),
      'partial' => StatusPill.warning('Sebagian'),
      'skipped' => StatusPill.neutral('Dilewati'),
      'rescheduled' => StatusPill.accent('Dijadwal ulang'),
      _ => StatusPill.neutral('Terjadwal'),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                routine.scheduledTime,
                style: AppTheme.tabularNumberStyle.copyWith(
                  fontSize: AppTokens.fsSmall,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  routine.title,
                  style: const TextStyle(
                    fontSize: AppTokens.fsBody,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.textPrimary,
                  ),
                ),
              ),
              pill,
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert,
                    size: 18, color: AppTokens.textSecondary),
                onSelected: (v) {
                  if (v == 'complete') onComplete();
                  if (v == 'partial') onPartial();
                  if (v == 'swap') onSwap();
                  if (v == 'swap_meal' && onSwapMeal != null) {
                    onSwapMeal!();
                  }
                  if (v == 'skip') {
                    onSkip();
                  }
                  if (v == 'edit') onEdit();
                  if (v == 'delete') onDelete();
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                      value: 'complete', child: Text('Tandai selesai')),
                  const PopupMenuItem(
                      value: 'partial', child: Text('Tandai sebagian')),
                  const PopupMenuItem(
                      value: 'swap', child: Text('Ganti dengan...')),
                  if (onSwapMeal != null)
                    const PopupMenuItem(
                        value: 'swap_meal', child: Text('Ganti menu makan')),
                  const PopupMenuItem(
                      value: 'skip', child: Text('Lewati (isi alasan)')),
                  const PopupMenuItem(
                      value: 'edit', child: Text('Ubah jadwal/deskripsi')),
                  const PopupMenuItem(value: 'delete', child: Text('Hapus')),
                ],
              ),
            ],
          ),
          if (routine.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              routine.description,
              style: const TextStyle(
                  fontSize: AppTokens.fsSmall, color: AppTokens.textSecondary),
            ),
          ],
          if (matchingMeal != null) ...[
            const SizedBox(height: 4),
            Text(
              'Menu rencana: ${matchingMeal!.food.name} (${matchingMeal!.entry.grams} g · ${matchingMeal!.kcal ?? '-'} kkal · P ${matchingMeal!.proteinG ?? '-'} g)',
              style: const TextStyle(
                  fontSize: AppTokens.fsSmall, color: AppTokens.dataHue),
            ),
          ],
          if (routine.swappedFromTitle != null) ...[
            const SizedBox(height: 2),
            Text(
              'Diganti dari: ${routine.swappedFromTitle}',
              style: const TextStyle(
                  fontSize: AppTokens.fsMin, color: AppTokens.textFaint),
            ),
          ],
          if (routine.skipReason != null) ...[
            const SizedBox(height: 2),
            Text(
              'Alasan lewati: ${routine.skipReason}',
              style: const TextStyle(
                  fontSize: AppTokens.fsMin, color: AppTokens.textFaint),
            ),
          ],
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                '${routine.durationMinutes} mnt',
                style: const TextStyle(
                    fontSize: AppTokens.fsMin, color: AppTokens.textFaint),
              ),
              const Spacer(),
              if (routine.status != 'completed')
                TextButton(
                  onPressed: onComplete,
                  child: const Text('Selesai'),
                ),
              TextButton(
                onPressed: onSwapMeal ?? onSwap,
                child: Text(onSwapMeal != null ? 'Ganti menu' : 'Ganti'),
              ),
              TextButton(
                onPressed: onSkip,
                child: const Text('Lewati'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
