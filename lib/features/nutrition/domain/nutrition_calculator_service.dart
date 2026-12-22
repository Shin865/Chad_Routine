import 'dart:math' as math;

enum BiologicalSex { male, female }

enum ActivityLevel { sedentary, light, moderate, active }

enum BodyConditionChoice {
  gainMuscle, // "Ingin menambah berat badan/massa otot"
  maintain, // "Merasa sudah sesuai"
  reduceFat, // "Ingin mengurangi lemak tubuh"
}

enum GoalType {
  muscleGain,
  maintenance,
  fatLoss,
}

class NutritionCalculationInput {
  final int age;
  final BiologicalSex sex;
  final ActivityLevel activityLevel;
  final BodyConditionChoice? bodyConditionChoice;
  final GoalType goalType;
  final double? weightKg;
  final double? heightCm;
  final List<String> medicalFlags;

  const NutritionCalculationInput({
    required this.age,
    required this.sex,
    required this.activityLevel,
    this.bodyConditionChoice,
    required this.goalType,
    this.weightKg,
    this.heightCm,
    this.medicalFlags = const [],
  });

  static GoalType defaultGoalForBodyCondition(BodyConditionChoice? choice) {
    return switch (choice) {
      BodyConditionChoice.gainMuscle => GoalType.muscleGain,
      BodyConditionChoice.reduceFat => GoalType.fatLoss,
      BodyConditionChoice.maintain || null => GoalType.maintenance,
    };
  }
}

class NutritionCalculationResult {
  final String formulaVersion;
  final bool isPortionOnlyMode;
  final bool safetyRestricted;
  final List<String> safetyWarnings;
  final String? bmiAlignmentNote;
  final double? bmi;
  final String? bmiCategory;
  final int? bmrKcal;
  final int? tdeeKcal;
  final double activityFactor;
  final int? targetKcal;
  final int? proteinG;
  final int? carbsG;
  final int? fatG;
  final int? fiberG;
  final int hydrationMl;
  final String explanationSummary;
  final bool wasClampedToSafeFloor;

  const NutritionCalculationResult({
    required this.formulaVersion,
    required this.isPortionOnlyMode,
    required this.safetyRestricted,
    required this.safetyWarnings,
    this.bmiAlignmentNote,
    this.bmi,
    this.bmiCategory,
    this.bmrKcal,
    this.tdeeKcal,
    required this.activityFactor,
    this.targetKcal,
    this.proteinG,
    this.carbsG,
    this.fatG,
    this.fiberG,
    required this.hydrationMl,
    required this.explanationSummary,
    this.wasClampedToSafeFloor = false,
  });
}

/// Layanan kalkulasi nutrisi deterministik.
/// AI tidak pernah menghitung atau mengubah angka di kelas ini.
class NutritionCalculatorService {
  static const String currentFormulaVersion = 'v1.0.0';
  static const int minSafeKcalMale = 1500;
  static const int minSafeKcalFemale = 1200;

  static double activityFactorFor(ActivityLevel level) {
    return switch (level) {
      ActivityLevel.sedentary => 1.20,
      ActivityLevel.light => 1.375,
      ActivityLevel.moderate => 1.55,
      ActivityLevel.active => 1.725,
    };
  }

  static int _hydrationBonusMl(ActivityLevel level) {
    return switch (level) {
      ActivityLevel.sedentary => 0,
      ActivityLevel.light => 250,
      ActivityLevel.moderate => 400,
      ActivityLevel.active => 600,
    };
  }

  static String _bmiCategoryLabel(double bmi) {
    if (bmi < 18.5) return 'Di bawah rentang umum (< 18,5)';
    if (bmi < 25.0) return 'Rentang umum (18,5–24,9)';
    if (bmi < 30.0) return 'Di atas rentang umum (25,0–29,9)';
    return 'Rentang tinggi (≥ 30,0)';
  }

  static String? _checkBmiAlignment(
    BodyConditionChoice? choice,
    double bmi,
  ) {
    if (choice == null) return null;
    if (choice == BodyConditionChoice.reduceFat && bmi < 18.5) {
      return 'BMI Anda saat ini di bawah 18,5. Penurunan lemak tidak disarankan secara otomatis; pertimbangkan fokus pada kekuatan dan asupan cukup.';
    }
    if (choice == BodyConditionChoice.maintain && (bmi < 18.5 || bmi >= 27.0)) {
      return 'Catatan netral: BMI skrining Anda berada di luar rentang 18,5–26,9. Anda tetap bebas memilih tujuan ini, dan dapat berkonsultasi dengan tenaga kesehatan bila perlu.';
    }
    if (choice == BodyConditionChoice.gainMuscle && bmi >= 30.0) {
      return 'Catatan netral: BMI skrining Anda ≥ 30,0. Fokus latihan kekuatan dan protein cukup dengan pemeliharaan/rekomposisi sering kali lebih nyaman daripada surplus besar.';
    }
    return null;
  }

  NutritionCalculationResult calculate(NutritionCalculationInput input) {
    final warnings = <String>[];
    final factor = activityFactorFor(input.activityLevel);

    // 1. Cek gerbang keselamatan usia & kondisi medis
    bool safetyRestricted = false;
    if (input.age < 18) {
      safetyRestricted = true;
      warnings.add(
        'Target kalori otomatis dinonaktifkan untuk usia di bawah 18 tahun. Gunakan panduan porsi seimbang dan konsultasikan dengan tenaga kesehatan.',
      );
    }
    if (input.medicalFlags.isNotEmpty) {
      safetyRestricted = true;
      warnings.add(
        'Karena terdapat kondisi khusus (${input.medicalFlags.join(", ")}), target surplus/defisit otomatis dinonaktifkan. Silakan berkonsultasi dengan dokter atau ahli gizi.',
      );
    }

    // 2. Jika berat atau tinggi tidak diisi -> Mode tanpa angka kalori (tidak menebak)
    if (input.weightKg == null ||
        input.heightCm == null ||
        input.weightKg! <= 0 ||
        input.heightCm! <= 0) {
      final baseHydration = (input.activityLevel == ActivityLevel.moderate ||
              input.activityLevel == ActivityLevel.active)
          ? 2300
          : 2000;

      return NutritionCalculationResult(
        formulaVersion: currentFormulaVersion,
        isPortionOnlyMode: true,
        safetyRestricted: safetyRestricted,
        safetyWarnings: warnings,
        activityFactor: factor,
        hydrationMl: baseHydration,
        explanationSummary:
            'Mode tanpa angka kalori aktif karena berat/tinggi badan belum diisi. Rekomendasi menggunakan porsi seimbang, kebiasaan harian, dan latihan bertahap.',
      );
    }

    final w = input.weightKg!;
    final h = input.heightCm!;
    final a = input.age;

    // 3. Hitung BMI (skrining)
    final heightM = h / 100.0;
    final bmi = double.parse((w / (heightM * heightM)).toStringAsFixed(1));
    final bmiCat = _bmiCategoryLabel(bmi);
    final alignmentNote = _checkBmiAlignment(input.bodyConditionChoice, bmi);

    // Pengaman BMI sangat rendah (< 18.5)
    if (bmi < 18.5) {
      if (input.goalType == GoalType.fatLoss) {
        safetyRestricted = true;
        warnings.add(
          'BMI di bawah 18,5: defisit kalori otomatis dinonaktifkan demi keselamatan. Pertimbangkan konsultasi dengan tenaga kesehatan.',
        );
      } else {
        warnings.add(
          'BMI berada di bawah 18,5. Pastikan asupan energi dan protein tercukupi; konsultasikan ke tenaga kesehatan bila ada penurunan berat tanpa sebab.',
        );
      }
    }

    // 4. Hitung BMR Mifflin-St Jeor
    final bmrRaw = input.sex == BiologicalSex.male
        ? (10.0 * w + 6.25 * h - 5.0 * a + 5.0)
        : (10.0 * w + 6.25 * h - 5.0 * a - 161.0);
    final bmr = bmrRaw.round();

    // 5. Hitung TDEE (estimasi)
    final tdee = (bmr * factor).round();

    // Hidrasi terkonfigurasi: 35 ml/kg + bonus aktivitas
    final hydrationMl =
        (w * 35.0).round() + _hydrationBonusMl(input.activityLevel);

    // Jika safetyRestricted aktif, hentikan di sini tanpa target surplus/defisit otomatis
    if (safetyRestricted) {
      return NutritionCalculationResult(
        formulaVersion: currentFormulaVersion,
        isPortionOnlyMode: true,
        safetyRestricted: true,
        safetyWarnings: warnings,
        bmiAlignmentNote: alignmentNote,
        bmi: bmi,
        bmiCategory: bmiCat,
        bmrKcal: bmr,
        tdeeKcal: tdee,
        activityFactor: factor,
        hydrationMl: hydrationMl,
        explanationSummary:
            'Target kalori otomatis dinonaktifkan oleh pengaman keselamatan. Gunakan catatan makanan dan panduan porsi seimbang.',
      );
    }

    // 6. Target kalori per tujuan
    int rawTarget = switch (input.goalType) {
      GoalType.muscleGain => tdee + 250,
      GoalType.maintenance => tdee,
      GoalType.fatLoss => tdee - 350,
    };

    final safeFloor =
        input.sex == BiologicalSex.male ? minSafeKcalMale : minSafeKcalFemale;
    bool wasClamped = false;
    if (rawTarget < safeFloor) {
      rawTarget = safeFloor;
      wasClamped = true;
      warnings.add(
        'Target kalori dijaga pada batas aman minimum ($safeFloor kkal/hari).',
      );
    }

    // 7. Makronutrien
    final proteinPerKg = switch (input.goalType) {
      GoalType.muscleGain => 1.8,
      GoalType.maintenance => 1.6,
      GoalType.fatLoss => 1.8,
    };
    final proteinG = (w * proteinPerKg).round();
    final proteinKcal = proteinG * 4;

    final minFatG = (w * 0.6).round();
    int fatG = math.max(minFatG, ((rawTarget * 0.25) / 9.0).round());
    // Pastikan protein + lemak tidak melebihi targetKcal
    if (proteinKcal + fatG * 9 > rawTarget) {
      fatG = math.max(0, ((rawTarget - proteinKcal) / 9.0).floor());
    }
    final fatKcal = fatG * 9;

    final remainingKcal = math.max(0, rawTarget - proteinKcal - fatKcal);
    final carbsG = (remainingKcal / 4.0).round();

    final fiberG = ((rawTarget / 1000.0) * 14.0).round();

    final goalLabel = switch (input.goalType) {
      GoalType.muscleGain => 'Muscle Gain (+250 kkal)',
      GoalType.maintenance => 'Maintenance / Rekomposisi (+0 kkal)',
      GoalType.fatLoss => 'Fat Loss Konservatif (-350 kkal)',
    };

    return NutritionCalculationResult(
      formulaVersion: currentFormulaVersion,
      isPortionOnlyMode: false,
      safetyRestricted: false,
      safetyWarnings: warnings,
      bmiAlignmentNote: alignmentNote,
      bmi: bmi,
      bmiCategory: bmiCat,
      bmrKcal: bmr,
      tdeeKcal: tdee,
      activityFactor: factor,
      targetKcal: rawTarget,
      proteinG: proteinG,
      carbsG: carbsG,
      fatG: fatG,
      fiberG: fiberG,
      hydrationMl: hydrationMl,
      wasClampedToSafeFloor: wasClamped,
      explanationSummary:
          'BMR Mifflin-St Jeor = $bmr kkal × faktor aktivitas $factor = estimasi TDEE $tdee kkal. Tujuan $goalLabel -> target $rawTarget kkal.',
    );
  }
}
