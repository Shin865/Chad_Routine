import 'package:flutter_test/flutter_test.dart';
import 'package:chad_routine/features/nutrition/domain/nutrition_calculator_service.dart';

void main() {
  final calc = NutritionCalculatorService();

  group('Golden Dataset - BMR, TDEE, Makro & Pengaman', () {
    test(
        'Kasus 1: Laki-laki dewasa, 25 thn, 65 kg, 172 cm, moderate, Muscle Gain',
        () {
      // Hitungan independen:
      // BMR = 10*65 + 6.25*172 - 5*25 + 5 = 650 + 1075 - 125 + 5 = 1605
      // TDEE = round(1605 * 1.55) = round(2487.75) = 2488
      // Target = 2488 + 250 = 2738
      // Protein = round(65 * 1.8) = 117 g (468 kkal)
      // Fat = max(round(65*0.6)=39, round(2738*0.25/9)=76) = 76 g (684 kkal)
      // Carbs = round((2738 - 468 - 684) / 4) = round(1586 / 4) = round(396.5) = 397 g
      // Fiber = round(2738 / 1000 * 14) = round(38.332) = 38 g
      // Hydration = round(65 * 35) + 400 = 2275 + 400 = 2675 ml
      final res = calc.calculate(const NutritionCalculationInput(
        age: 25,
        sex: BiologicalSex.male,
        activityLevel: ActivityLevel.moderate,
        bodyConditionChoice: BodyConditionChoice.gainMuscle,
        goalType: GoalType.muscleGain,
        weightKg: 65,
        heightCm: 172,
      ));

      expect(res.isPortionOnlyMode, false);
      expect(res.safetyRestricted, false);
      expect(res.bmrKcal, 1605);
      expect(res.tdeeKcal, 2488);
      expect(res.targetKcal, 2738);
      expect(res.proteinG, 117);
      expect(res.fatG, 76);
      expect(res.carbsG, 397);
      expect(res.fiberG, 38);
      expect(res.hydrationMl, 2675);

      // Konsistensi kkal makro vs target (toleransi pembulatan +-10 kkal)
      final macroKcal = res.proteinG! * 4 + res.fatG! * 9 + res.carbsG! * 4;
      expect((macroKcal - res.targetKcal!).abs(), lessThanOrEqualTo(10));
    });

    test('Kasus 2: Perempuan dewasa, 30 thn, 58 kg, 160 cm, light, Maintenance',
        () {
      // BMR = 10*58 + 6.25*160 - 5*30 - 161 = 580 + 1000 - 150 - 161 = 1269
      // TDEE = round(1269 * 1.375) = round(1744.875) = 1745
      // Target = 1745
      // Protein = round(58 * 1.6) = round(92.8) = 93 g (372 kkal)
      // Fat = max(35, round(1745*0.25/9)=48) = 48 g (432 kkal)
      // Carbs = round((1745 - 372 - 432) / 4) = round(941 / 4) = round(235.25) = 235 g
      final res = calc.calculate(const NutritionCalculationInput(
        age: 30,
        sex: BiologicalSex.female,
        activityLevel: ActivityLevel.light,
        bodyConditionChoice: BodyConditionChoice.maintain,
        goalType: GoalType.maintenance,
        weightKg: 58,
        heightCm: 160,
      ));

      expect(res.bmrKcal, 1269);
      expect(res.tdeeKcal, 1745);
      expect(res.targetKcal, 1745);
      expect(res.proteinG, 93);
      expect(res.fatG, 48);
      expect(res.carbsG, 235);
      expect(res.hydrationMl, 58 * 35 + 250);
    });

    test(
        'Kasus 3: Batas keras kalori minimum aman pada perempuan bertubuh kecil (Fat Loss)',
        () {
      // 45 kg, 150 cm, 40 thn, sedentary -> BMR = 450 + 937.5 - 200 - 161 = 1026.5 -> 1027
      // TDEE = round(1027 * 1.2) = 1232 -> TDEE - 350 = 882 -> harus di-clamp ke 1200!
      final res = calc.calculate(const NutritionCalculationInput(
        age: 40,
        sex: BiologicalSex.female,
        activityLevel: ActivityLevel.sedentary,
        bodyConditionChoice: BodyConditionChoice.reduceFat,
        goalType: GoalType.fatLoss,
        weightKg: 45,
        heightCm: 150,
      ));

      expect(res.wasClampedToSafeFloor, true);
      expect(res.targetKcal, 1200);
    });

    test(
        'Kasus 4: Tanpa berat/tinggi -> Mode tanpa angka kalori, tidak ada BMR/TDEE karangan',
        () {
      final res = calc.calculate(const NutritionCalculationInput(
        age: 26,
        sex: BiologicalSex.male,
        activityLevel: ActivityLevel.moderate,
        bodyConditionChoice: BodyConditionChoice.gainMuscle,
        goalType: GoalType.muscleGain,
      ));

      expect(res.isPortionOnlyMode, true);
      expect(res.bmrKcal, isNull);
      expect(res.tdeeKcal, isNull);
      expect(res.targetKcal, isNull);
      expect(res.proteinG, isNull);
      expect(res.hydrationMl, 2300);
    });

    test(
        'Kasus 5: Pengaman BMI sangat rendah (<18.5) + pilih Fat Loss menonaktifkan defisit',
        () {
      final res = calc.calculate(const NutritionCalculationInput(
        age: 24,
        sex: BiologicalSex.male,
        activityLevel: ActivityLevel.light,
        bodyConditionChoice: BodyConditionChoice.reduceFat,
        goalType: GoalType.fatLoss,
        weightKg: 48,
        heightCm: 175,
      ));

      expect(res.bmi!, lessThan(18.5));
      expect(res.safetyRestricted, true);
      expect(res.targetKcal, isNull);
      expect(res.safetyWarnings, isNotEmpty);
    });

    test(
        'Kasus 6: Ketidakselarasan BMI vs pilihan "Merasa sudah sesuai" memunculkan catatan netral',
        () {
      final res = calc.calculate(const NutritionCalculationInput(
        age: 28,
        sex: BiologicalSex.male,
        activityLevel: ActivityLevel.light,
        bodyConditionChoice: BodyConditionChoice.maintain,
        goalType: GoalType.maintenance,
        weightKg: 95,
        heightCm: 170,
      ));

      expect(res.bmiAlignmentNote, isNotNull);
      expect(res.safetyRestricted, false);
      expect(res.targetKcal, isNotNull);
    });

    test(
        'Kasus 7: Usia < 18 atau kondisi medis menonaktifkan target kalori otomatis',
        () {
      final resMinor = calc.calculate(const NutritionCalculationInput(
        age: 16,
        sex: BiologicalSex.male,
        activityLevel: ActivityLevel.moderate,
        goalType: GoalType.muscleGain,
        weightKg: 60,
        heightCm: 170,
      ));
      expect(resMinor.safetyRestricted, true);
      expect(resMinor.targetKcal, isNull);

      final resMedical = calc.calculate(const NutritionCalculationInput(
        age: 30,
        sex: BiologicalSex.female,
        activityLevel: ActivityLevel.light,
        goalType: GoalType.fatLoss,
        weightKg: 70,
        heightCm: 160,
        medicalFlags: ['pregnant'],
      ));
      expect(resMedical.safetyRestricted, true);
      expect(resMedical.targetKcal, isNull);
    });
  });
}
