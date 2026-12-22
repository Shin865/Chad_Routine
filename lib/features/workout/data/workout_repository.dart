import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/utils/formatters.dart';
import '../domain/gym_recommendation_service.dart';
import '../domain/workout_planner_service.dart';
import 'exercise_seed_service.dart';

class WorkoutSetWithExercise {
  final WorkoutSet set;
  final Exercise exercise;
  const WorkoutSetWithExercise({required this.set, required this.exercise});
}

class WorkoutRepository {
  final AppDatabase _db;
  WorkoutRepository(this._db);

  Future<List<Exercise>> getExercises({
    String? muscleGroup,
    String? mode,
    String? equipment,
    String? level,
    bool favoritesOnly = false,
    String? query,
  }) async {
    final all = await (_db.select(_db.exercises)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isFavorite),
            (t) => OrderingTerm.asc(t.muscleGroup),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();

    final q = query?.trim().toLowerCase() ?? '';
    return all.where((e) {
      if (favoritesOnly && !e.isFavorite) return false;
      if (muscleGroup != null &&
          muscleGroup.isNotEmpty &&
          e.muscleGroup != muscleGroup) {
        return false;
      }
      if (mode != null &&
          mode.isNotEmpty &&
          e.mode != 'both' &&
          e.mode != mode) {
        return false;
      }
      if (equipment != null &&
          equipment.isNotEmpty &&
          e.equipment != equipment) {
        return false;
      }
      if (level != null && level.isNotEmpty && e.level != level) {
        return false;
      }
      if (q.isNotEmpty &&
          !e.name.toLowerCase().contains(q) &&
          !e.muscleGroup.toLowerCase().contains(q) &&
          !e.equipment.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> toggleExerciseFavorite(int exerciseId, bool isFav) async {
    await (_db.update(_db.exercises)..where((t) => t.id.equals(exerciseId)))
        .write(ExercisesCompanion(isFavorite: Value(isFav)));
  }

  Future<List<Exercise>> getEquivalentAlternatives(Exercise target) async {
    final sameMuscle = await getExercises(muscleGroup: target.muscleGroup);
    return sameMuscle.where((e) => e.id != target.id).toList();
  }

  Future<Set<String>> getRecentTrainedMuscleGroups48h() async {
    final cutoff = DateTime.now().subtract(const Duration(hours: 48));
    final recentSessions = await (_db.select(_db.workoutSessions)
          ..where((t) =>
              t.status.equals('completed') &
              t.completedAt.isBiggerOrEqualValue(cutoff)))
        .get();
    if (recentSessions.isEmpty) return {};

    final sessionIds = recentSessions.map((s) => s.id).toList();
    final rows = await (_db.select(_db.workoutSets)
          ..where(
              (t) => t.sessionId.isIn(sessionIds) & t.isCompleted.equals(true)))
        .join([
      innerJoin(_db.exercises,
          _db.exercises.id.equalsExp(_db.workoutSets.exerciseId)),
    ]).get();

    return rows
        .map((r) => r.readTable(_db.exercises).muscleGroup.toLowerCase())
        .toSet();
  }

  Future<Map<int, int>> getLastWeightByExerciseId() async {
    final rows = await (_db.select(_db.workoutSets)
          ..where((t) =>
              t.isCompleted.equals(true) & t.weightKgX10.isBiggerThanValue(0))
          ..orderBy([(t) => OrderingTerm.desc(t.id)]))
        .get();
    final map = <int, int>{};
    for (final s in rows) {
      map.putIfAbsent(s.exerciseId, () => s.weightKgX10);
    }
    return map;
  }

  Future<WorkoutSession?> getInProgressSession() {
    return (_db.select(_db.workoutSessions)
          ..where((t) => t.status.equals('in_progress'))
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Stream<WorkoutSession?> watchInProgressSession() {
    return (_db.select(_db.workoutSessions)
          ..where((t) => t.status.equals('in_progress'))
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .watchSingleOrNull();
  }

  Stream<List<WorkoutSetWithExercise>> watchSetsForSession(int sessionId) {
    final query = (_db.select(_db.workoutSets)
          ..where((t) => t.sessionId.equals(sessionId))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .join([
      innerJoin(_db.exercises,
          _db.exercises.id.equalsExp(_db.workoutSets.exerciseId)),
    ]);

    return query.watch().map((rows) {
      return rows
          .map((r) => WorkoutSetWithExercise(
                set: r.readTable(_db.workoutSets),
                exercise: r.readTable(_db.exercises),
              ))
          .toList();
    });
  }

  Future<int> startPlannedSession(WorkoutPlanResult plan) async {
    final existing = await getInProgressSession();
    if (existing != null) return existing.id;

    final sessionId = await _db.into(_db.workoutSessions).insert(
          WorkoutSessionsCompanion.insert(
            dateKey: IdFormatters.dateKey(DateTime.now()),
            programType: plan.programType,
            status: 'in_progress',
          ),
        );

    for (final item in plan.items) {
      for (int s = 1; s <= item.sets; s++) {
        await _db.into(_db.workoutSets).insert(
              WorkoutSetsCompanion.insert(
                sessionId: sessionId,
                exerciseId: item.exercise.id,
                setOrder: s,
                targetReps: item.targetReps,
              ),
            );
      }
    }
    return sessionId;
  }

  Future<int> startGymRecommendationSession(GymWorkoutPlan plan) async {
    final existing = await getInProgressSession();
    if (existing != null) return existing.id;

    final sessionId = await _db.into(_db.workoutSessions).insert(
          WorkoutSessionsCompanion.insert(
            dateKey: IdFormatters.dateKey(DateTime.now()),
            programType: 'gym_recommended_${plan.targetDurationMinutes}m',
            activityCategory: const Value('strength'),
            status: 'in_progress',
          ),
        );

    for (final rec in plan.recommendations) {
      for (int s = 1; s <= rec.sets; s++) {
        await _db.into(_db.workoutSets).insert(
              WorkoutSetsCompanion.insert(
                sessionId: sessionId,
                exerciseId: rec.exercise.id,
                setOrder: s,
                targetReps: rec.targetReps,
              ),
            );
      }
    }
    return sessionId;
  }

  /// Catat sesi olahraga non-gym atau aktivitas fisik (kardio, rekreasi, mobilitas, kantor).
  /// Kalori terbakar tidak disimpan sebagai angka pasti.
  Future<int> logSportActivitySession({
    required String dateKey,
    required String sportSlug,
    required String activityCategory,
    required int durationMinutes,
    required int rpe,
    bool painReported = false,
    String? painArea,
    String notes = '',
  }) async {
    return _db.into(_db.workoutSessions).insert(
          WorkoutSessionsCompanion.insert(
            dateKey: dateKey,
            programType: 'sport',
            activityCategory: Value(activityCategory),
            sportSlug: Value(sportSlug),
            rpe: Value(rpe),
            status: 'completed',
            durationMinutes: Value(durationMinutes),
            painReported: Value(painReported),
            painArea: Value(painArea),
            notes: Value(notes),
            completedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> addExerciseToSession(int sessionId, Exercise exercise,
      {int sets = 3, int targetReps = 10}) async {
    for (int s = 1; s <= sets; s++) {
      await _db.into(_db.workoutSets).insert(
            WorkoutSetsCompanion.insert(
              sessionId: sessionId,
              exerciseId: exercise.id,
              setOrder: s,
              targetReps: targetReps,
            ),
          );
    }
  }

  Future<void> updateSet({
    required int setId,
    int? actualReps,
    int? weightKgX10,
    int? rpe,
    bool? isCompleted,
    bool? goodTechnique,
    bool? painFelt,
  }) async {
    await (_db.update(_db.workoutSets)..where((t) => t.id.equals(setId))).write(
      WorkoutSetsCompanion(
        actualReps:
            actualReps != null ? Value(actualReps) : const Value.absent(),
        weightKgX10:
            weightKgX10 != null ? Value(weightKgX10) : const Value.absent(),
        rpe: rpe != null ? Value(rpe) : const Value.absent(),
        isCompleted:
            isCompleted != null ? Value(isCompleted) : const Value.absent(),
        goodTechnique:
            goodTechnique != null ? Value(goodTechnique) : const Value.absent(),
        painFelt: painFelt != null ? Value(painFelt) : const Value.absent(),
      ),
    );
  }

  Future<void> completeSession({
    required int sessionId,
    required int durationMinutes,
    bool painReported = false,
    String? painArea,
    String notes = '',
  }) async {
    await (_db.update(_db.workoutSessions)
          ..where((t) => t.id.equals(sessionId)))
        .write(
      WorkoutSessionsCompanion(
        status: const Value('completed'),
        durationMinutes: Value(durationMinutes),
        painReported: Value(painReported),
        painArea: Value(painArea),
        notes: Value(notes),
        completedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<WorkoutSession>> watchCompletedHistory() {
    return (_db.select(_db.workoutSessions)
          ..where((t) => t.status.equals('completed'))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Stream<List<WorkoutSession>> watchThisWeekSessions() {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    final mondayKey = IdFormatters.dateKey(monday);
    return (_db.select(_db.workoutSessions)
          ..where((t) =>
              t.status.equals('completed') &
              t.dateKey.isBiggerOrEqualValue(mondayKey)))
        .watch();
  }
}

final exerciseSeedServiceProvider = Provider<ExerciseSeedService>((ref) {
  return ExerciseSeedService(ref.watch(appDatabaseProvider));
});

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepository(ref.watch(appDatabaseProvider));
});

final inProgressSessionProvider = StreamProvider<WorkoutSession?>((ref) {
  return ref.watch(workoutRepositoryProvider).watchInProgressSession();
});

final completedWorkoutHistoryProvider =
    StreamProvider<List<WorkoutSession>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchCompletedHistory();
});

final thisWeekWorkoutSessionsProvider =
    StreamProvider<List<WorkoutSession>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchThisWeekSessions();
});
