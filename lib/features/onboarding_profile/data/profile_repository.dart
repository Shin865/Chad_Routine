import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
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
    return (_db.select(_db.nutritionTargets)
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .watchSingleOrNull();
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
