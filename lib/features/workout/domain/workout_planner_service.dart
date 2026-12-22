import '../../../core/database/app_database.dart';

class PlannedExerciseItem {
  final Exercise exercise;
  final int sets;
  final int targetReps;
  final int restSeconds;

  const PlannedExerciseItem({
    required this.exercise,
    required this.sets,
    required this.targetReps,
    required this.restSeconds,
  });
}

class WorkoutPlanResult {
  final String
      programType; // 'full_body_a' | 'full_body_b' | 'short_20m' | 'recovery_walk'
  final String title;
  final String description;
  final List<PlannedExerciseItem> items;
  final List<String> safetyNotes;

  const WorkoutPlanResult({
    required this.programType,
    required this.title,
    required this.description,
    required this.items,
    required this.safetyNotes,
  });
}

class OverloadDecision {
  final bool shouldIncrease;
  final String recommendation;
  final String reason;

  const OverloadDecision({
    required this.shouldIncrease,
    required this.recommendation,
    required this.reason,
  });
}

class WorkoutPlannerService {
  static const List<String> allMuscleGroups = [
    'dada',
    'punggung',
    'bahu',
    'biseps',
    'triseps',
    'core',
    'kuadrisep',
    'hamstring',
    'glute',
    'betis',
  ];

  /// Menyusun program beginner full body 3 hari/minggu (A/B bergantian) atau versi singkat 20 menit.
  /// Mendukung rotasi gerakan setara berdasarkan rotationIndex agar tidak monoton.
  WorkoutPlanResult buildSessionPlan({
    required List<Exercise> allExercises,
    required String workoutMode, // 'home' | 'gym'
    required bool isSessionB,
    int availableMinutes = 45,
    String? painArea,
    String? bodyConditionChoice,
    int rotationIndex = 0,
  }) {
    final safetyNotes = <String>[
      'Hentikan latihan segera jika muncul nyeri tajam/sendi, pusing, mual, atau sesak napas.',
    ];

    // Filter mode & nyeri
    final painLower = painArea?.trim().toLowerCase() ?? '';
    final eligible = allExercises.where((e) {
      final modeMatch = e.mode == 'both' || e.mode == workoutMode;
      if (!modeMatch) return false;
      if (painLower.isNotEmpty) {
        if (e.muscleGroup.toLowerCase().contains(painLower) ||
            e.secondaryMuscles.toLowerCase().contains(painLower) ||
            e.name.toLowerCase().contains(painLower)) {
          return false;
        }
      }
      return true;
    }).toList();

    if (painLower.isNotEmpty) {
      safetyNotes.add(
        'Gerakan terkait area "$painArea" dihentikan otomatis dari rekomendasi. Disarankan evaluasi oleh tenaga kesehatan bila nyeri berlanjut.',
      );
    }

    final desiredMuscles = isSessionB
        ? ['hamstring', 'bahu', 'kuadrisep', 'biseps', 'glute', 'betis']
        : ['kuadrisep', 'dada', 'punggung', 'triseps', 'core'];

    final selected = <Exercise>[];
    for (final muscle in desiredMuscles) {
      final pool = eligible.where((e) => e.muscleGroup == muscle).toList();
      if (pool.isNotEmpty) {
        selected.add(pool[rotationIndex % pool.length]);
      }
    }
    if (selected.isEmpty && eligible.isNotEmpty) {
      selected.addAll(eligible.take(4));
    }

    final isShort = availableMinutes <= 25;
    final finalExercises = isShort ? selected.take(3).toList() : selected;
    final setsPerExercise = isShort ? 2 : 3;

    final goalDesc = switch (bodyConditionChoice) {
      'gainMuscle' =>
        'Fokus Full Body Pemula 3x/minggu untuk merangsang hipertrofi bertahap & pemulihan optimal.',
      'reduceFat' =>
        'Latihan kekuatan Full Body untuk menjaga massa otot selama defisit konservatif, padukan dengan jalan kaki.',
      _ =>
        'Latihan kekuatan Full Body untuk membangun kebugaran dan komposisi tubuh seimbang.',
    };

    return WorkoutPlanResult(
      programType:
          isShort ? 'short_20m' : (isSessionB ? 'full_body_b' : 'full_body_a'),
      title: isShort
          ? 'Sesi Ringkas $availableMinutes Menit (${isSessionB ? "B" : "A"})'
          : (isSessionB ? 'Full Body B (Pemula)' : 'Full Body A (Pemula)'),
      description: isShort
          ? 'Versi singkat dari sesi terjadwal agar tetap konsisten tanpa melewatkan latihan atau menggandakan beban esok hari.'
          : goalDesc,
      items: finalExercises
          .map((e) => PlannedExerciseItem(
                exercise: e,
                sets: setsPerExercise,
                targetReps: e.slug == 'forearm_plank' ? 30 : 10,
                restSeconds: isShort ? 45 : 75,
              ))
          .toList(),
      safetyNotes: safetyNotes,
    );
  }

  /// Aturan Progressive Overload aman & deterministik.
  OverloadDecision evaluateProgressiveOverload({
    required bool allTargetRepsMet,
    required bool goodTechnique,
    required bool painFelt,
    required int? lastSleepDurationMinutes,
    required int currentWeightKgX10,
    required int currentTargetReps,
  }) {
    if (painFelt) {
      return const OverloadDecision(
        shouldIncrease: false,
        recommendation: 'Hentikan kenaikan beban & evaluasi gerakan',
        reason:
            'Terdapat laporan nyeri pada sesi sebelumnya. Prioritaskan keselamatan sendi/otot.',
      );
    }
    if (!goodTechnique) {
      return const OverloadDecision(
        shouldIncrease: false,
        recommendation: 'Pertahankan beban & perbaiki teknik',
        reason:
            'Teknik belum konsisten baik. Kuasai kontrol gerakan sebelum menambah beban/repetisi.',
      );
    }
    if (lastSleepDurationMinutes != null && lastSleepDurationMinutes < 360) {
      return const OverloadDecision(
        shouldIncrease: false,
        recommendation: 'Pertahankan beban (pemulihan kurang)',
        reason:
            'Durasi tidur tercatat < 6 jam. Pemulihan belum optimal untuk progressive overload.',
      );
    }
    if (!allTargetRepsMet) {
      return const OverloadDecision(
        shouldIncrease: false,
        recommendation:
            'Pertahankan beban hingga seluruh set mencapai target repetisi',
        reason: 'Target repetisi pada semua set belum tercapai.',
      );
    }

    if (currentWeightKgX10 > 0) {
      final nextWeight =
          (currentWeightKgX10 + 10) / 10.0; // +1.0 kg konservatif
      return OverloadDecision(
        shouldIncrease: true,
        recommendation:
            'Naikkan beban ringan ke ${nextWeight.toStringAsFixed(1)} kg (atau +1 repetisi)',
        reason:
            'Target repetisi tercapai dengan teknik baik, tanpa nyeri, dan pemulihan memadai.',
      );
    } else {
      return OverloadDecision(
        shouldIncrease: true,
        recommendation:
            'Tambah +2 repetisi menjadi ${currentTargetReps + 2} repetisi per set',
        reason:
            'Target repetisi tercapai dengan teknik baik, tanpa nyeri, dan pemulihan memadai.',
      );
    }
  }
}
