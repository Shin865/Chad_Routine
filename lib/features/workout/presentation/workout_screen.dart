import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_visuals.dart';
import '../../../core/widgets/state_views.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../../routine/presentation/skip_reason_sheet.dart';
import '../../wellness/data/wellness_repository.dart';
import '../data/workout_repository.dart';
import '../domain/gym_equipment_guide.dart';
import '../domain/gym_recommendation_service.dart';
import '../domain/workout_planner_service.dart';

class WorkoutScreen extends ConsumerStatefulWidget {
  const WorkoutScreen({super.key});

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  String _selectedMuscle = '';
  String _selectedEquipment = '';
  String _selectedLevel = '';
  bool _favoritesOnly = false;
  int _availableMinutes = 45;
  bool _isSessionB = false;
  int _rotationIndex = 0;
  final Set<String> _selectedGymEquipments = {'machine', 'dumbbell', 'bench'};
  final _painCtrl = TextEditingController();
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _painCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(activeProfileProvider).valueOrNull;
    final activeSessionAsync = ref.watch(inProgressSessionProvider);
    final historyAsync = ref.watch(completedWorkoutHistoryProvider);
    final mode = profile?.preferredWorkoutMode ?? 'home';

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Latihan'),
          actions: [
            IconButton(
              tooltip: 'Panduan alat gym',
              icon: const Icon(Icons.build_outlined),
              onPressed: () => _showEquipmentGuideSheet(context),
            ),
            IconButton(
              tooltip: 'Pilih olahraga dan rekomendasi',
              icon: const Icon(Icons.directions_run_outlined),
              onPressed: () => context.push('/sport-options'),
            ),
            IconButton(
              tooltip: 'Atribusi media',
              icon: const Icon(Icons.photo_library_outlined),
              onPressed: () => context.push('/media-attribution'),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Program & Logger'),
              Tab(text: 'Rekomendasi Gym'),
              Tab(text: 'Gerakan (10 Otot)'),
              Tab(text: 'Riwayat'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildProgramAndLoggerTab(context, mode,
                profile?.bodyConditionChoice, activeSessionAsync),
            _buildGymRecommendationTab(
                context, profile?.bodyConditionChoice, activeSessionAsync),
            _buildExerciseLibraryTab(context),
            _buildHistoryTab(historyAsync),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramAndLoggerTab(
    BuildContext context,
    String mode,
    String? bodyChoice,
    AsyncValue<WorkoutSession?> activeSessionAsync,
  ) {
    final activeSession = activeSessionAsync.valueOrNull;
    if (activeSession != null) {
      return _ActiveSessionLogger(session: activeSession);
    }

    return FutureBuilder<List<Exercise>>(
      future: ref.read(workoutRepositoryProvider).getExercises(mode: mode),
      builder: (context, snap) {
        if (!snap.hasData) return const LoadingStateView();
        final plan = WorkoutPlannerService().buildSessionPlan(
          allExercises: snap.data!,
          workoutMode: mode,
          isSessionB: _isSessionB,
          availableMinutes: _availableMinutes,
          painArea: _painCtrl.text,
          bodyConditionChoice: bodyChoice,
          rotationIndex: _rotationIndex,
        );

        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          children: [
            Container(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: AppTokens.warningBg,
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                border: Border.all(color: AppTokens.warningBorder),
              ),
              child: const Text(
                'Keselamatan: Hentikan latihan segera jika muncul nyeri tajam/sendi, pusing, mual, atau sesak napas.',
                style: TextStyle(
                    fontSize: AppTokens.fsSmall, color: AppTokens.warning),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            plan.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: AppTokens.fsSection,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _rotationIndex++),
                          child: const Text('Rotasi variasi'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      plan.description,
                      style: const TextStyle(
                        color: AppTokens.textSecondary,
                        fontSize: AppTokens.fsSmall,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Full Body A'),
                          selected: !_isSessionB,
                          onSelected: (_) =>
                              setState(() => _isSessionB = false),
                        ),
                        ChoiceChip(
                          label: const Text('Full Body B'),
                          selected: _isSessionB,
                          onSelected: (_) => setState(() => _isSessionB = true),
                        ),
                        ChoiceChip(
                          label: const Text('45 Menit'),
                          selected: _availableMinutes == 45,
                          onSelected: (_) =>
                              setState(() => _availableMinutes = 45),
                        ),
                        ChoiceChip(
                          label: const Text('Singkat 20 Menit'),
                          selected: _availableMinutes == 20,
                          onSelected: (_) =>
                              setState(() => _availableMinutes = 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LabeledField(
                      label: 'Filter area nyeri/cedera (opsional)',
                      child: TextField(
                        controller: _painCtrl,
                        decoration: const InputDecoration(
                            hintText: 'Mis. bahu atau lutut'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...plan.items.map((item) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: item.exercise.startImageAsset != null
                              ? ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(AppTokens.radiusSm),
                                  child: Image.asset(
                                    item.exercise.startImageAsset!,
                                    width: 48,
                                    height: 36,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const SizedBox(
                                  width: 48,
                                  height: 36,
                                  child: Icon(Icons.fitness_center_outlined,
                                      size: 18),
                                ),
                          title: Text(item.exercise.name),
                          subtitle: Text(
                            '${item.sets} set × ${item.targetReps} rep · Istirahat ${item.restSeconds} dtk',
                          ),
                          onTap: () =>
                              _showExerciseDetailDialog(context, item.exercise),
                        )),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: plan.items.isEmpty
                            ? null
                            : () => ref
                                .read(workoutRepositoryProvider)
                                .startPlannedSession(plan),
                        child: const Text('Mulai sesi latihan (auto-save)'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => context.push('/sport-options'),
                            child: const Text('Pilih olahraga lain'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () async {
                            final outcome = await showSkipReasonBottomSheet(
                              context: context,
                              ref: ref,
                              dateKey: IdFormatters.dateKey(DateTime.now()),
                              targetKind: 'workout',
                              itemTitle: plan.title,
                            );
                            if (outcome != null && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(outcome.advice.advice)),
                              );
                            }
                          },
                          child: const Text('Lewati'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGymRecommendationTab(
    BuildContext context,
    String? bodyChoice,
    AsyncValue<WorkoutSession?> activeSessionAsync,
  ) {
    final activeSession = activeSessionAsync.valueOrNull;
    if (activeSession != null) {
      return _ActiveSessionLogger(session: activeSession);
    }

    final sleepLogs = ref.watch(recentSleepLogsProvider).valueOrNull ?? [];
    final lastSleepMins =
        sleepLogs.isNotEmpty ? sleepLogs.first.durationMinutes : null;

    return FutureBuilder<(List<Exercise>, Set<String>, Map<int, int>)>(
      future: Future.wait([
        ref.read(workoutRepositoryProvider).getExercises(),
        ref.read(workoutRepositoryProvider).getRecentTrainedMuscleGroups48h(),
        ref.read(workoutRepositoryProvider).getLastWeightByExerciseId(),
      ]).then((res) => (
            res[0] as List<Exercise>,
            res[1] as Set<String>,
            res[2] as Map<int, int>,
          )),
      builder: (context, snap) {
        if (!snap.hasData) return const LoadingStateView();
        final (allEx, recent48h, lastWeights) = snap.data!;
        final gymPlan = GymRecommendationService().recommendToday(
          allExercises: allEx,
          availableEquipments: _selectedGymEquipments,
          isSessionB: _isSessionB,
          availableMinutes: _availableMinutes,
          recentMuscles48h: recent48h,
          lastSleepDurationMinutes: lastSleepMins,
          painArea: _painCtrl.text,
          lastWeightKgX10ByExerciseId: lastWeights,
          bodyConditionChoice: bodyChoice,
        );

        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          children: [
            Container(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: AppTokens.warningBg,
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                border: Border.all(color: AppTokens.warningBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: gymPlan.safetyAlerts
                    .map((a) => Text('• $a',
                        style: const TextStyle(
                            fontSize: AppTokens.fsSmall,
                            color: AppTokens.warning)))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Peralatan gym tersedia',
                style: TextStyle(
                    fontWeight: FontWeight.w500, fontSize: AppTokens.fsBody)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: ['machine', 'dumbbell', 'barbell', 'cable', 'bench']
                  .map((eq) {
                return FilterChip(
                  label: Text(eq),
                  selected: _selectedGymEquipments.contains(eq),
                  onSelected: (v) => setState(() {
                    if (v) {
                      _selectedGymEquipments.add(eq);
                    } else {
                      _selectedGymEquipments.remove(eq);
                    }
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [20, 30, 45, 60].map((m) {
                return ChoiceChip(
                  label: Text('$m mnt'),
                  selected: _availableMinutes == m,
                  onSelected: (_) => setState(() => _availableMinutes = m),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(gymPlan.sessionLabel,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: AppTokens.fsSection)),
                    const SizedBox(height: 4),
                    Text(gymPlan.summaryReason,
                        style: const TextStyle(
                            fontSize: AppTokens.fsSmall,
                            color: AppTokens.textSecondary)),
                    const Divider(height: 20),
                    ...gymPlan.recommendations.map((rec) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: rec.exercise.startImageAsset != null
                              ? ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(AppTokens.radiusSm),
                                  child: Image.asset(
                                      rec.exercise.startImageAsset!,
                                      width: 48,
                                      height: 36,
                                      fit: BoxFit.cover),
                                )
                              : const SizedBox(
                                  width: 48,
                                  height: 36,
                                  child: Icon(Icons.fitness_center_outlined,
                                      size: 18)),
                          title: Text(
                              '${rec.exercise.name}${rec.isCompound ? " (Majemuk)" : ""}'),
                          subtitle: Text(
                            '${rec.sets} set × ${rec.targetReps} rep · Istirahat ${rec.restSeconds} dtk\n'
                            'Beban: ${rec.initialLoadGuidance}\n'
                            'Alasan: ${rec.reason}',
                          ),
                          isThreeLine: true,
                          onTap: () =>
                              _showExerciseDetailDialog(context, rec.exercise),
                        )),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: gymPlan.recommendations.isEmpty
                            ? null
                            : () => ref
                                .read(workoutRepositoryProvider)
                                .startGymRecommendationSession(gymPlan),
                        child: const Text('Mulai latihan gym hari ini'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildExerciseLibraryTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: AppTokens.spaceLg),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: TextField(
            controller: _searchCtrl,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search, size: 18),
              hintText: 'Cari gerakan, otot, atau alat...',
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          child: Container(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            decoration: BoxDecoration(
              color: AppTokens.surface,
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
              border: Border.all(color: AppTokens.border),
            ),
            child: MuscleMapFilter(
              recoveringMuscles: const {},
              selectedMuscle: _selectedMuscle.isEmpty ? null : _selectedMuscle,
              onSelectMuscle: (m) => setState(() => _selectedMuscle = m ?? ''),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: FilterChip(
                  label: const Text('Favorit'),
                  selected: _favoritesOnly,
                  onSelected: (v) => setState(() => _favoritesOnly = v),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: FilterChip(
                  label: const Text('Semua otot'),
                  selected: _selectedMuscle.isEmpty,
                  onSelected: (_) => setState(() => _selectedMuscle = ''),
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          child: Row(
            children: [
              for (final eq in const [
                '',
                'bodyweight',
                'dumbbell',
                'resistance_band',
                'machine',
                'barbell',
                'cable'
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(eq.isEmpty ? 'Semua alat' : eq),
                    selected: _selectedEquipment == eq,
                    onSelected: (_) => setState(() => _selectedEquipment = eq),
                  ),
                ),
              for (final lv in const ['', 'beginner', 'intermediate'])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(lv.isEmpty ? 'Semua level' : lv),
                    selected: _selectedLevel == lv,
                    onSelected: (_) => setState(() => _selectedLevel = lv),
                  ),
                ),
            ],
          ),
        ),
        FutureBuilder<List<Exercise>>(
          future: ref.read(workoutRepositoryProvider).getExercises(
                muscleGroup: _selectedMuscle.isEmpty ? null : _selectedMuscle,
                equipment:
                    _selectedEquipment.isEmpty ? null : _selectedEquipment,
                level: _selectedLevel.isEmpty ? null : _selectedLevel,
                favoritesOnly: _favoritesOnly,
                query: _searchCtrl.text,
              ),
          builder: (context, snap) {
            if (!snap.hasData) return const LoadingStateView();
            final list = snap.data!;
            if (list.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(AppTokens.spaceLg),
                child: EmptyStateView(
                  title: 'Tidak ada gerakan yang cocok',
                  subtitle:
                      'Coba longgarkan filter otot, alat, atau kata kunci pencarian.',
                ),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final ex = list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: ex.startImageAsset != null
                        ? ClipRRect(
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                            child: Image.asset(
                              ex.startImageAsset!,
                              width: 52,
                              height: 39,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const SizedBox(
                            width: 52,
                            height: 39,
                            child: Icon(Icons.description_outlined,
                                size: 18, color: AppTokens.textSecondary),
                          ),
                    title: Text(ex.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(
                      '${ex.muscleGroup} · ${ex.equipment} · ${ex.level}${ex.hasFullMedia ? '' : ' · Teks (PARTIAL)'}',
                    ),
                    trailing: IconButton(
                      tooltip: 'Favorit',
                      icon: Icon(
                        ex.isFavorite ? Icons.star : Icons.star_border,
                        color: ex.isFavorite
                            ? AppTokens.dataHue
                            : AppTokens.textSecondary,
                      ),
                      onPressed: () async {
                        await ref
                            .read(workoutRepositoryProvider)
                            .toggleExerciseFavorite(ex.id, !ex.isFavorite);
                        setState(() {});
                      },
                    ),
                    onTap: () => _showExerciseDetailDialog(context, ex),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildHistoryTab(AsyncValue<List<WorkoutSession>> historyAsync) {
    return historyAsync.when(
      loading: () => const LoadingStateView(),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: ErrorStateView(
          message: 'Gagal memuat riwayat latihan.',
          onRetry: () => ref.invalidate(completedWorkoutHistoryProvider),
        ),
      ),
      data: (sessions) {
        if (sessions.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(AppTokens.spaceLg),
            child: EmptyStateView(
              title: 'Belum ada riwayat latihan',
              subtitle:
                  'Selesaikan sesi latihan pertama Anda untuk melihat progres performa.',
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          itemCount: sessions.length,
          itemBuilder: (_, i) {
            final s = sessions[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline,
                    color: AppTokens.positive),
                title: Text('${s.programType} · ${s.dateKey}'),
                subtitle: Text(
                  'Durasi: ${s.durationMinutes} mnt${s.painReported ? ' · Nyeri dilaporkan (${s.painArea ?? "-"})' : ''}',
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showExerciseDetailDialog(BuildContext context, Exercise ex) {
    final steps = (jsonDecode(ex.stepsJson) as List).map((e) => '$e').toList();
    final alts =
        (jsonDecode(ex.alternativesJson) as List).map((e) => '$e').toList();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ex.name),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (ex.startImageAsset != null && ex.endImageAsset != null) ...[
                const Text(
                  'Cubit atau geser gambar untuk memperbesar:',
                  style: TextStyle(
                      fontSize: AppTokens.fsMin,
                      color: AppTokens.textSecondary),
                ),
                const SizedBox(height: 6),
                Semantics(
                  label: ex.imageAccessibilityDesc,
                  child: Column(
                    children: [
                      InteractiveViewer(
                        minScale: 1.0,
                        maxScale: 3.0,
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          child: Image.asset(ex.startImageAsset!,
                              fit: BoxFit.contain),
                        ),
                      ),
                      const SizedBox(height: 8),
                      InteractiveViewer(
                        minScale: 1.0,
                        maxScale: 3.0,
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          child: Image.asset(ex.endImageAsset!,
                              fit: BoxFit.contain),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ] else
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: StatusPill.warning(
                      'PARTIAL: Gambar belum tersedia (mode teks)'),
                ),
              Text(
                'Target otot: ${ex.muscleGroup} (${ex.secondaryMuscles})',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              const Text('Langkah gerakan:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              ...steps.asMap().entries.map((e) => Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text('${e.key + 1}. ${e.value}'),
                  )),
              const SizedBox(height: 8),
              Text('Kesalahan umum: ${ex.commonMistakes}'),
              const SizedBox(height: 6),
              Text('Keselamatan: ${ex.safetyWarning}',
                  style: const TextStyle(color: AppTokens.warning)),
              if (alts.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('Alternatif setara: ${alts.join(", ")}'),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final equiv = await ref
                  .read(workoutRepositoryProvider)
                  .getEquivalentAlternatives(ex);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              _showEquivalentExercisesSheet(context, ex, equiv);
            },
            child: const Text('Lihat gerakan setara'),
          ),
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
        ],
      ),
    );
  }

  void _showEquipmentGuideSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.45,
        maxChildSize: 0.92,
        builder: (_, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          children: [
            const Text(
              'Panduan alat latihan',
              style: TextStyle(
                fontSize: AppTokens.fsSection,
                fontWeight: FontWeight.w600,
                color: AppTokens.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '15 alat umum rumah & gym. Ketuk untuk lihat cara setel.',
              style: TextStyle(
                fontSize: AppTokens.fsSmall,
                color: AppTokens.textSecondary,
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            ...GymEquipmentGuide.items.map((item) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppTokens.ground,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: AppTokens.fsBody,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.textPrimary,
                              ),
                            ),
                          ),
                          StatusPill.neutral(item.category),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: item.muscles
                            .map((m) => StatusPill.accent(m))
                            .toList(),
                      ),
                      const SizedBox(height: 8),
                      for (var i = 0; i < item.setupSteps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: Text(
                            '${i + 1}. ${item.setupSteps[i]}',
                            style: const TextStyle(
                              fontSize: AppTokens.fsSmall,
                              color: AppTokens.textPrimary,
                            ),
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        'Hindari: ${item.warning}',
                        style: const TextStyle(
                          fontSize: AppTokens.fsMin,
                          color: AppTokens.warning,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  void _showEquivalentExercisesSheet(
      BuildContext context, Exercise current, List<Exercise> equiv) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTokens.surface,
      builder: (ctx) => ListView(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        children: [
          Text(
            'Variasi setara untuk otot ${current.muscleGroup}:',
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: AppTokens.fsSection),
          ),
          const SizedBox(height: 8),
          ...equiv.map((e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.name),
                subtitle: Text('${e.equipment} · ${e.level} · ${e.mode}'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showExerciseDetailDialog(context, e);
                },
              )),
        ],
      ),
    );
  }
}

class _ActiveSessionLogger extends ConsumerWidget {
  final WorkoutSession session;
  const _ActiveSessionLogger({required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setsStream =
        ref.watch(workoutRepositoryProvider).watchSetsForSession(session.id);

    return StreamBuilder<List<WorkoutSetWithExercise>>(
      stream: setsStream,
      builder: (context, snap) {
        final sets = snap.data ?? [];
        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          children: [
            Container(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: AppTokens.dataHueTint,
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                border: Border.all(color: AppTokens.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.save_outlined,
                      color: AppTokens.dataHue, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Sesi aktif (${session.programType}) tersimpan otomatis. Dimulai ${IdFormatters.time(session.startedAt)}.',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTokens.textPrimary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ...sets.map((item) {
              final s = item.set;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: s.isCompleted,
                            onChanged: (v) =>
                                ref.read(workoutRepositoryProvider).updateSet(
                                      setId: s.id,
                                      isCompleted: v ?? false,
                                      actualReps: s.actualReps ?? s.targetReps,
                                    ),
                          ),
                          Expanded(
                            child: Text(
                              '${item.exercise.name} — Set ${s.setOrder}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                          if (s.painFelt) StatusPill.negative('Nyeri'),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Target: ${s.targetReps} rep'),
                          const SizedBox(width: 12),
                          Text('Aktual: ${s.actualReps ?? s.targetReps} rep'),
                          const SizedBox(width: 12),
                          Text('Beban: ${s.weightKgX10 / 10} kg'),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        children: [
                          ActionChip(
                            label: const Text('+1 Rep'),
                            onPressed: () =>
                                ref.read(workoutRepositoryProvider).updateSet(
                                      setId: s.id,
                                      actualReps:
                                          (s.actualReps ?? s.targetReps) + 1,
                                    ),
                          ),
                          ActionChip(
                            label: const Text('+2.5 kg'),
                            onPressed: () =>
                                ref.read(workoutRepositoryProvider).updateSet(
                                      setId: s.id,
                                      weightKgX10: s.weightKgX10 + 25,
                                    ),
                          ),
                          FilterChip(
                            label: const Text('Teknik baik'),
                            selected: s.goodTechnique,
                            onSelected: (v) =>
                                ref.read(workoutRepositoryProvider).updateSet(
                                      setId: s.id,
                                      goodTechnique: v,
                                    ),
                          ),
                          FilterChip(
                            label: const Text('Lapor nyeri'),
                            selected: s.painFelt,
                            onSelected: (v) =>
                                ref.read(workoutRepositoryProvider).updateSet(
                                      setId: s.id,
                                      painFelt: v,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () async {
                final elapsed =
                    DateTime.now().difference(session.startedAt).inMinutes;
                final anyPain = sets.any((e) => e.set.painFelt);
                await ref.read(workoutRepositoryProvider).completeSession(
                      sessionId: session.id,
                      durationMinutes: elapsed > 0 ? elapsed : 20,
                      painReported: anyPain,
                      painArea: anyPain ? 'Dilaporkan pada set' : null,
                    );
              },
              child: const Text('Selesaikan sesi latihan'),
            ),
          ],
        );
      },
    );
  }
}
