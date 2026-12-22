import 'dart:convert';
import '../../../core/database/app_database.dart';

class GymExerciseRecommendation {
  final Exercise exercise;
  final bool isCompound;
  final int sets;
  final int targetReps;
  final String initialLoadGuidance;
  final int restSeconds;
  final String reason;
  final List<String> alternatives;

  const GymExerciseRecommendation({
    required this.exercise,
    required this.isCompound,
    required this.sets,
    required this.targetReps,
    required this.initialLoadGuidance,
    required this.restSeconds,
    required this.reason,
    required this.alternatives,
  });
}

class GymWorkoutPlan {
  final String sessionLabel;
  final int targetDurationMinutes;
  final int estimatedDurationMinutes;
  final List<GymExerciseRecommendation> recommendations;
  final List<String> safetyAlerts;
  final String summaryReason;

  const GymWorkoutPlan({
    required this.sessionLabel,
    required this.targetDurationMinutes,
    required this.estimatedDurationMinutes,
    required this.recommendations,
    required this.safetyAlerts,
    required this.summaryReason,
  });
}

class GymRecommendationService {
  static const List<String> allGymEquipments = [
    'machine',
    'dumbbell',
    'barbell',
    'cable',
    'bench',
    'bodyweight',
    'matras',
  ];

  static bool _isCompoundSlug(String slug) {
    return const {
      'bodyweight_squat',
      'chest_press_gym',
      'push_up',
      'db_row',
      'overhead_press',
      'romanian_deadlift',
      'split_lunge',
      'glute_bridge',
    }.contains(slug);
  }

  /// Menghasilkan rencana Latihan Gym Hari Ini secara deterministik.
  GymWorkoutPlan recommendToday({
    required List<Exercise> allExercises,
    required Set<String> availableEquipments,
    required bool isSessionB,
    required int availableMinutes, // 20, 30, 45, 60
    Set<String> recentMuscles48h = const {},
    int? lastSleepDurationMinutes,
    String? painArea,
    Map<int, int> lastWeightKgX10ByExerciseId = const {},
    String? bodyConditionChoice,
  }) {
    final safetyAlerts = <String>[
      'Hentikan latihan segera jika muncul nyeri tajam/sendi, pusing, mual, atau sesak napas.',
    ];

    final painLower = painArea?.trim().toLowerCase() ?? '';
    if (painLower.isNotEmpty) {
      safetyAlerts.add(
        'Gerakan terkait area "$painArea" dihapus otomatis dari rekomendasi. Pertimbangkan evaluasi tenaga kesehatan bila nyeri berlanjut.',
      );
    }

    final isFatigued =
        lastSleepDurationMinutes != null && lastSleepDurationMinutes < 360;
    if (isFatigued) {
      safetyAlerts.add(
        'Tidur terakhir < 6 jam: volume latihan diturunkan sedikit dan kenaikan beban ditahan demi pemulihan.',
      );
    }

    // Filter mode gym/both, peralatan tersedia, nyeri, dan recovery 48 jam
    final eligible = allExercises.where((e) {
      if (e.mode != 'gym' && e.mode != 'both') return false;
      final eqOk = availableEquipments.isEmpty ||
          availableEquipments.contains(e.equipment) ||
          e.equipment == 'bodyweight';
      if (!eqOk) return false;
      if (painLower.isNotEmpty &&
          (e.muscleGroup.toLowerCase().contains(painLower) ||
              e.secondaryMuscles.toLowerCase().contains(painLower) ||
              e.name.toLowerCase().contains(painLower))) {
        return false;
      }
      if (recentMuscles48h.contains(e.muscleGroup.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    // Prioritas program A / B
    final prioritySlugs = isSessionB
        ? [
            'romanian_deadlift',
            'overhead_press',
            'split_lunge',
            'glute_bridge',
            'biceps_curl',
            'standing_calf_raise',
          ]
        : [
            'chest_press_gym',
            'push_up',
            'bodyweight_squat',
            'db_row',
            'triceps_dip',
            'forearm_plank',
          ];

    final ordered = <Exercise>[];
    for (final slug in prioritySlugs) {
      final ex = eligible.where((e) => e.slug == slug).firstOrNull;
      if (ex != null && !ordered.any((o) => o.id == ex.id)) {
        ordered.add(ex);
      }
    }
    for (final ex in eligible) {
      if (!ordered.any((o) => o.id == ex.id)) {
        ordered.add(ex);
      }
    }

    // Urutkan gerakan majemuk (compound) terlebih dahulu
    ordered.sort((a, b) {
      final ac = _isCompoundSlug(a.slug) ? 0 : 1;
      final bc = _isCompoundSlug(b.slug) ? 0 : 1;
      return ac.compareTo(bc);
    });

    // Variasi waktu 20 / 30 / 45 / 60 menit dari sesi yang sama
    final (maxExercises, baseSets, restSec) = switch (availableMinutes) {
      <= 20 => (3, 2, 45),
      <= 30 => (4, 2, 60),
      <= 45 => (5, 3, 75),
      _ => (6, 3, 90),
    };

    final finalSets = isFatigued ? (baseSets > 1 ? baseSets - 1 : 1) : baseSets;
    final picked = ordered.take(maxExercises).toList();

    final recs = picked.map((ex) {
      final isComp = _isCompoundSlug(ex.slug);
      final prevWeight = lastWeightKgX10ByExerciseId[ex.id];
      final loadGuide = (prevWeight != null && prevWeight > 0)
          ? 'Riwayat terakhir ${(prevWeight / 10).toStringAsFixed(1)} kg (pertahankan atau naikkan bertahap jika teknik baik)'
          : 'Mulai ringan, pilih beban yang membuat 2–3 repetisi cadangan (RIR 2–3)';

      final alts =
          (jsonDecode(ex.alternativesJson) as List).map((e) => '$e').toList();

      return GymExerciseRecommendation(
        exercise: ex,
        isCompound: isComp,
        sets: finalSets,
        targetReps: ex.slug == 'forearm_plank' ? 30 : (isComp ? 8 : 12),
        initialLoadGuidance: loadGuide,
        restSeconds: restSec,
        reason: isComp
            ? 'Gerakan majemuk utama untuk melatih ${ex.muscleGroup} secara efisien.'
            : 'Gerakan pendukung untuk melengkapi otot ${ex.muscleGroup}.',
        alternatives: alts,
      );
    }).toList();

    final estDur = recs.isEmpty ? 0 : (recs.length * finalSets * 2 + 5);

    return GymWorkoutPlan(
      sessionLabel:
          'Latihan Gym Hari Ini (${isSessionB ? "Program B" : "Program A"} • $availableMinutes mnt)',
      targetDurationMinutes: availableMinutes,
      estimatedDurationMinutes: estDur,
      recommendations: recs,
      safetyAlerts: safetyAlerts,
      summaryReason:
          'Disusun untuk pemula (${bodyConditionChoice ?? "pemeliharaan"}), mengutamakan gerakan majemuk terlebih dahulu, menghindari otot yang baru dilatih <48 jam${painLower.isNotEmpty ? ", serta mengecualikan area nyeri ($painArea)" : ""}.',
    );
  }
}
