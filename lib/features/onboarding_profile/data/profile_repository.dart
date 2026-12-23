import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/utils/formatters.dart';
import '../../nutrition/domain/nutrition_calculator_service.dart';

class ProfileRepository {
  final AppDatabase _db;
  final NutritionCalculatorService _calculator;

  ProfileRepository(this._db, this._calculator);

  Stream<UserProfile?> watchActiveProfile() {
    return (_db.select(_db.userProfiles)
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .watchSingleOrNull();
  }

  Future<UserProfile?> getActiveProfile() {
    return (_db.select(_db.userProfiles)
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Stream<NutritionTarget?> watchLatestTarget() {
    final todayKey = IdFormatters.dateKey(DateTime.now());
    return watchEffectiveTargetForDate(todayKey);
  }

  /// Mengambil target yang berlaku untuk [dateKey]:
  /// prioritas target 'today_only' untuk dateKey tersebut, jika tidak ada
  /// gunakan target 'ongoing' terbaru (custom atau auto).
  Stream<NutritionTarget?> watchEffectiveTargetForDate(String dateKey) {
    return (_db.select(_db.nutritionTargets)
          ..orderBy([(t) => OrderingTerm.desc(t.id)]))
        .watch()
        .map((rows) {
      if (rows.isEmpty) return null;
      final todayOnly = rows
          .where(
              (r) => r.scope == 'today_only' && r.effectiveDateKey == dateKey)
          .firstOrNull;
      if (todayOnly != null) return todayOnly;
      return rows.where((r) => r.scope != 'today_only').firstOrNull ??
          rows.first;
    });
  }

  Future<CustomTargetValidationResult> saveCustomTarget({
    required int targetKcal,
    required int proteinG,
    int? carbsG,
    int? fatG,
    required String scope, // 'today_only' | 'ongoing'
    required String dateKey,
  }) async {
    final profile = await getActiveProfile();
    if (profile == null) {
      return const CustomTargetValidationResult(
        isValid: false,
        errorMessage: 'Profil belum diisi.',
      );
    }

    final sex = BiologicalSex.values.firstWhere(
      (e) => e.name == profile.biologicalSex,
      orElse: () => BiologicalSex.male,
    );
    final flags = (jsonDecode(profile.medicalFlagsJson) as List)
        .map((e) => e.toString())
        .toList();
    final weightKg =
        profile.weightKgX10 != null ? profile.weightKgX10! / 10.0 : null;

    final validation = _calculator.validateCustomTarget(
      targetKcal: targetKcal,
      proteinG: proteinG,
      carbsG: carbsG,
      fatG: fatG,
      sex: sex,
      weightKg: weightKg,
      age: profile.age,
      medicalFlags: flags,
    );

    if (!validation.isValid) return validation;

    final fiberG = ((targetKcal / 1000.0) * 14.0).round();
    final latest = await getLatestTarget();
    final hydrationMl = latest?.hydrationMl ?? 2000;
    final noteParts = <String>[
      'Target sendiri (${scope == 'today_only' ? 'hari ini saja' : 'berlaku seterusnya'}).',
      if (validation.carbsAutoFromRemainder)
        'Karbohidrat dihitung dari sisa energi (4/4/9).',
      if (validation.fatAutoFromRemainder)
        'Lemak dihitung dari sisa energi (4/4/9).',
    ];

    await _db.into(_db.nutritionTargets).insert(
          NutritionTargetsCompanion.insert(
            profileId: profile.id,
            targetKcal: Value(targetKcal),
            proteinG: Value(proteinG),
            carbsG: Value(validation.resolvedCarbsG),
            fatG: Value(validation.resolvedFatG),
            fiberG: Value(fiberG),
            hydrationMl: hydrationMl,
            bmrKcal: Value(latest?.bmrKcal),
            tdeeKcal: Value(latest?.tdeeKcal),
            formulaVersion: NutritionCalculatorService.currentFormulaVersion,
            sourceNote: noteParts.join(' '),
            isPortionOnlyMode: const Value(false),
            targetSource: const Value('user_entered'),
            effectiveDateKey: Value(dateKey),
            scope: Value(scope),
            carbsAutoFromRemainder: Value(validation.carbsAutoFromRemainder),
            fatAutoFromRemainder: Value(validation.fatAutoFromRemainder),
          ),
        );

    return validation;
  }

  Future<NutritionCalculationResult?> revertToAutoTarget() async {
    final profile = await getActiveProfile();
    if (profile == null) return null;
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
    final allergies = (jsonDecode(profile.allergiesJson) as List)
        .map((e) => e.toString())
        .toList();
    final flags = (jsonDecode(profile.medicalFlagsJson) as List)
        .map((e) => e.toString())
        .toList();

    return saveProfileAndRecalculate(
      name: profile.name,
      age: profile.age,
      sex: sex,
      activityLevel: act,
      bodyConditionChoice: bodyChoice,
      overrideGoalType: goal,
      weightKg:
          profile.weightKgX10 != null ? profile.weightKgX10! / 10.0 : null,
      heightCm:
          profile.heightCmX10 != null ? profile.heightCmX10! / 10.0 : null,
      calorieHiddenMode: profile.calorieHiddenMode,
      allergies: allergies,
      medicalFlags: flags,
      preferredWorkoutMode: profile.preferredWorkoutMode,
      workdayMode: profile.workdayMode,
    );
  }

  Future<NutritionTarget?> getLatestTarget() {
    return (_db.select(_db.nutritionTargets)
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<NutritionTarget>> getTargetHistory() {
    return (_db.select(_db.nutritionTargets)
          ..orderBy([(t) => OrderingTerm.desc(t.id)]))
        .get();
  }

  Future<bool> hasAcceptedDisclaimer() async {
    final row = await (_db.select(_db.consentRecords)
          ..where((t) =>
              t.consentType.equals('health_disclaimer') &
              t.accepted.equals(true))
          ..limit(1))
        .getSingleOrNull();
    return row != null;
  }

  Future<void> recordConsent({
    required String consentType,
    required String version,
    required bool accepted,
  }) async {
    await _db.into(_db.consentRecords).insert(
          ConsentRecordsCompanion.insert(
            consentType: consentType,
            version: version,
            accepted: accepted,
          ),
        );
  }

  /// Simpan atau perbarui profil dan buat snapshot NutritionTargets baru
  /// tanpa menimpa riwayat target atau log konsumsi masa lalu.
  Future<NutritionCalculationResult> saveProfileAndRecalculate({
    String name = 'Pengguna',
    required int age,
    required BiologicalSex sex,
    required ActivityLevel activityLevel,
    BodyConditionChoice? bodyConditionChoice,
    GoalType? overrideGoalType,
    double? weightKg,
    double? heightCm,
    bool calorieHiddenMode = false,
    List<String> allergies = const [],
    List<String> medicalFlags = const [],
    String preferredWorkoutMode = 'home',
    String workdayMode = 'normal',
  }) async {
    final goalType = overrideGoalType ??
        NutritionCalculationInput.defaultGoalForBodyCondition(
          bodyConditionChoice,
        );

    final calcResult = _calculator.calculate(
      NutritionCalculationInput(
        age: age,
        sex: sex,
        activityLevel: activityLevel,
        bodyConditionChoice: bodyConditionChoice,
        goalType: goalType,
        weightKg: weightKg,
        heightCm: heightCm,
        medicalFlags: medicalFlags,
      ),
    );

    final existing = await getActiveProfile();
    final weightX10 = weightKg != null ? (weightKg * 10).round() : null;
    final heightX10 = heightCm != null ? (heightCm * 10).round() : null;

    final int profileId;
    if (existing == null) {
      profileId = await _db.into(_db.userProfiles).insert(
            UserProfilesCompanion.insert(
              name: Value(name),
              age: age,
              biologicalSex: sex.name,
              activityLevel: activityLevel.name,
              bodyConditionChoice: Value(bodyConditionChoice?.name),
              goalType: goalType.name,
              weightKgX10: Value(weightX10),
              heightCmX10: Value(heightX10),
              calorieHiddenMode: Value(calorieHiddenMode),
              allergiesJson: Value(jsonEncode(allergies)),
              medicalFlagsJson: Value(jsonEncode(medicalFlags)),
              safetyRestricted: Value(calcResult.safetyRestricted),
              preferredWorkoutMode: Value(preferredWorkoutMode),
              workdayMode: Value(workdayMode),
            ),
          );
    } else {
      profileId = existing.id;
      await (_db.update(_db.userProfiles)..where((t) => t.id.equals(profileId)))
          .write(
        UserProfilesCompanion(
          name: Value(name),
          age: Value(age),
          biologicalSex: Value(sex.name),
          activityLevel: Value(activityLevel.name),
          bodyConditionChoice: Value(bodyConditionChoice?.name),
          goalType: Value(goalType.name),
          weightKgX10: Value(weightX10),
          heightCmX10: Value(heightX10),
          calorieHiddenMode: Value(calorieHiddenMode),
          allergiesJson: Value(jsonEncode(allergies)),
          medicalFlagsJson: Value(jsonEncode(medicalFlags)),
          safetyRestricted: Value(calcResult.safetyRestricted),
          preferredWorkoutMode: Value(preferredWorkoutMode),
          workdayMode: Value(workdayMode),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }

    // Simpan snapshot target baru (riwayat tidak ditimpa)
    await _db.into(_db.nutritionTargets).insert(
          NutritionTargetsCompanion.insert(
            profileId: profileId,
            targetKcal: Value(calcResult.targetKcal),
            proteinG: Value(calcResult.proteinG),
            carbsG: Value(calcResult.carbsG),
            fatG: Value(calcResult.fatG),
            fiberG: Value(calcResult.fiberG),
            hydrationMl: calcResult.hydrationMl,
            bmrKcal: Value(calcResult.bmrKcal),
            tdeeKcal: Value(calcResult.tdeeKcal),
            formulaVersion: calcResult.formulaVersion,
            sourceNote: calcResult.explanationSummary,
            isPortionOnlyMode: Value(calcResult.isPortionOnlyMode),
          ),
        );

    return calcResult;
  }

  Future<void> toggleCalorieHiddenMode(bool hidden) async {
    final existing = await getActiveProfile();
    if (existing == null) return;
    await (_db.update(_db.userProfiles)..where((t) => t.id.equals(existing.id)))
        .write(UserProfilesCompanion(
      calorieHiddenMode: Value(hidden),
      updatedAt: Value(DateTime.now()),
    ));
  }

  Future<void> updateWorkdayMode(String mode) async {
    final existing = await getActiveProfile();
    if (existing == null) return;
    await (_db.update(_db.userProfiles)..where((t) => t.id.equals(existing.id)))
        .write(UserProfilesCompanion(
      workdayMode: Value(mode),
      updatedAt: Value(DateTime.now()),
    ));
  }
}

final nutritionCalculatorProvider = Provider<NutritionCalculatorService>(
  (ref) => NutritionCalculatorService(),
);

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(nutritionCalculatorProvider),
  );
});

final activeProfileProvider = StreamProvider<UserProfile?>((ref) {
  return ref.watch(profileRepositoryProvider).watchActiveProfile();
});

final latestTargetProvider = StreamProvider<NutritionTarget?>((ref) {
  return ref.watch(profileRepositoryProvider).watchLatestTarget();
});
