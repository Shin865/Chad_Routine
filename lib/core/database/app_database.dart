import 'package:drift/drift.dart';
import 'db_connection.dart';

part 'app_database.g.dart';

class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withDefault(const Constant('Pengguna'))();
  IntColumn get age => integer()();
  TextColumn get biologicalSex => text()(); // 'male' | 'female'
  TextColumn get activityLevel =>
      text()(); // 'sedentary' | 'light' | 'moderate' | 'active'
  TextColumn get bodyConditionChoice => text()
      .nullable()(); // 'gain_muscle' | 'maintain' | 'reduce_fat' | null (skipped)
  TextColumn get goalType =>
      text()(); // 'muscle_gain' | 'maintenance' | 'fat_loss'
  IntColumn get weightKgX10 => integer().nullable()();
  IntColumn get heightCmX10 => integer().nullable()();
  BoolColumn get calorieHiddenMode =>
      boolean().withDefault(const Constant(false))();
  TextColumn get allergiesJson => text().withDefault(const Constant('[]'))();
  TextColumn get medicalFlagsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get safetyRestricted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get preferredWorkoutMode =>
      text().withDefault(const Constant('home'))(); // 'home' | 'gym'
  TextColumn get workdayMode => text().withDefault(const Constant(
      'normal'))(); // 'normal' | 'office' | 'field' | 'wfh' | 'shift' | 'overtime' | 'travel' | 'limited_time' | 'fasting'
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class NutritionTargets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(UserProfiles, #id)();
  IntColumn get targetKcal => integer().nullable()();
  IntColumn get proteinG => integer().nullable()();
  IntColumn get carbsG => integer().nullable()();
  IntColumn get fatG => integer().nullable()();
  IntColumn get fiberG => integer().nullable()();
  IntColumn get hydrationMl => integer()();
  IntColumn get bmrKcal => integer().nullable()();
  IntColumn get tdeeKcal => integer().nullable()();
  TextColumn get formulaVersion => text()();
  TextColumn get sourceNote => text()();
  BoolColumn get isPortionOnlyMode =>
      boolean().withDefault(const Constant(false))();
  TextColumn get targetSource =>
      text().withDefault(const Constant('auto'))(); // 'auto' | 'user_entered'
  TextColumn get effectiveDateKey => text().nullable()(); // 'YYYY-MM-DD'
  TextColumn get scope => text()
      .withDefault(const Constant('ongoing'))(); // 'today_only' | 'ongoing'
  BoolColumn get carbsAutoFromRemainder =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get fatAutoFromRemainder =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class FoodItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get altNames => text().withDefault(const Constant(''))();
  TextColumn get category =>
      text()(); // 'pokok' | 'protein_hewani' | 'protein_nabati' | 'sayur' | 'buah' | 'warung' | 'snack' | 'minuman'
  TextColumn get state => text()
      .withDefault(const Constant('cooked'))(); // 'raw' | 'cooked' | 'ready'
  IntColumn get kcalPer100g => integer().nullable()();
  IntColumn get proteinGX10Per100g => integer().nullable()();
  IntColumn get carbsGX10Per100g => integer().nullable()();
  IntColumn get fatGX10Per100g => integer().nullable()();
  IntColumn get fiberGX10Per100g => integer().nullable()();
  IntColumn get sodiumMgPer100g => integer().nullable()();
  TextColumn get dataSource =>
      text()(); // 'reference' | 'estimated' | 'user_entered' | 'actual' | 'ai_estimated'
  TextColumn get sourceDetail => text()();
  IntColumn get completenessScore =>
      integer().withDefault(const Constant(100))();
  IntColumn get estimatedPriceIdrPer100g => integer().nullable()();
  IntColumn get prepTimeMinutes => integer().withDefault(const Constant(10))();
  BoolColumn get noCook => boolean().withDefault(const Constant(false))();
  TextColumn get allergenTagsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  BoolColumn get isMyFood => boolean().withDefault(const Constant(false))();
  TextColumn get confidenceLevel =>
      text().withDefault(const Constant('medium'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class FoodPortions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get foodId =>
      integer().references(FoodItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get label =>
      text()(); // 'centong' | 'potong' | 'gelas' | 'mangkuk' | 'sendok' | 'porsi'
  IntColumn get grams => integer()();
  IntColumn get minGrams => integer().nullable()();
  IntColumn get maxGrams => integer().nullable()();
  BoolColumn get isEstimated => boolean().withDefault(const Constant(false))();
}

class FoodRecipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get servings => integer().withDefault(const Constant(1))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  IntColumn get prepTimeMinutes => integer().withDefault(const Constant(15))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class FoodRecipeIngredients extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get recipeId =>
      integer().references(FoodRecipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get foodId =>
      integer().references(FoodItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get grams => integer()();
}

class FoodDiaryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()(); // 'YYYY-MM-DD'
  TextColumn get mealSlot =>
      text()(); // 'sarapan' | 'snack_pagi' | 'makan_siang' | 'snack_sore' | 'makan_malam' | 'snack_malam'
  IntColumn get foodId => integer()
      .nullable()
      .references(FoodItems, #id, onDelete: KeyAction.setNull)();
  IntColumn get recipeId => integer()
      .nullable()
      .references(FoodRecipes, #id, onDelete: KeyAction.setNull)();
  TextColumn get foodNameSnapshot => text()();
  IntColumn get grams => integer()();
  IntColumn get kcal => integer().nullable()();
  IntColumn get proteinGX10 => integer().nullable()();
  IntColumn get carbsGX10 => integer().nullable()();
  IntColumn get fatGX10 => integer().nullable()();
  IntColumn get fiberGX10 => integer().nullable()();
  BoolColumn get hasUnknownNutrients =>
      boolean().withDefault(const Constant(false))();
  TextColumn get dataSource => text()();
  TextColumn get confidenceLevel =>
      text().withDefault(const Constant('medium'))();
  IntColumn get estimatedKcalMin => integer().nullable()();
  IntColumn get estimatedKcalMax => integer().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();
}

class MealPlanEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  TextColumn get mealSlot => text()();
  IntColumn get foodId =>
      integer().references(FoodItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get grams => integer()();
  IntColumn get estimatedCostIdr => integer().nullable()();
  IntColumn get plannedKcal => integer().nullable()();
  IntColumn get plannedProteinG => integer().nullable()();
  TextColumn get replacedFromFoodName => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
}

class Exercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get name => text()();
  TextColumn get muscleGroup => text()(); // 10 kelompok otot
  TextColumn get secondaryMuscles => text().withDefault(const Constant(''))();
  TextColumn get mode => text()(); // 'home' | 'gym' | 'both'
  TextColumn get equipment =>
      text()(); // 'bodyweight' | 'dumbbell' | 'resistance_band' | 'matras' | 'machine' | 'barbell' | 'cable' | 'bench'
  TextColumn get level => text().withDefault(const Constant('beginner'))();
  TextColumn get stepsJson => text()(); // JSON list of numbered steps
  TextColumn get commonMistakes => text()();
  TextColumn get safetyWarning => text()();
  TextColumn get alternativesJson => text().withDefault(const Constant('[]'))();
  TextColumn get startImageAsset => text().nullable()();
  TextColumn get endImageAsset => text().nullable()();
  TextColumn get imageAccessibilityDesc => text()();
  BoolColumn get hasFullMedia => boolean().withDefault(const Constant(true))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
}

class WorkoutSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  TextColumn get programType =>
      text()(); // 'full_body_a' | 'full_body_b' | 'recovery_walk' | 'short_20m' | 'custom' | 'sport'
  TextColumn get activityCategory =>
      text().withDefault(const Constant('strength'))();
  TextColumn get sportSlug => text().nullable()();
  IntColumn get rpe => integer().nullable()();
  TextColumn get status => text()(); // 'in_progress' | 'completed' | 'aborted'
  IntColumn get durationMinutes => integer().withDefault(const Constant(0))();
  BoolColumn get painReported => boolean().withDefault(const Constant(false))();
  TextColumn get painArea => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get completedAt => dateTime().nullable()();
}

class WorkoutSets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId =>
      integer().references(WorkoutSessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get exerciseId =>
      integer().references(Exercises, #id, onDelete: KeyAction.cascade)();
  IntColumn get setOrder => integer()();
  IntColumn get targetReps => integer()();
  IntColumn get actualReps => integer().nullable()();
  IntColumn get weightKgX10 => integer().withDefault(const Constant(0))();
  IntColumn get rpe => integer().nullable()(); // 1..10
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get goodTechnique => boolean().withDefault(const Constant(true))();
  BoolColumn get painFelt => boolean().withDefault(const Constant(false))();
}

class DailyRoutines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  TextColumn get title => text()();
  TextColumn get category =>
      text()(); // 'wake' | 'hydration' | 'meal' | 'work_activity' | 'move' | 'workout' | 'recovery' | 'sleep'
  TextColumn get scheduledTime => text()(); // 'HH:mm'
  IntColumn get durationMinutes => integer().withDefault(const Constant(15))();
  TextColumn get status => text().withDefault(const Constant(
      'planned'))(); // 'planned' | 'completed' | 'partial' | 'skipped' | 'rescheduled'
  TextColumn get workdayMode => text().withDefault(const Constant('normal'))();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get purpose => text().withDefault(const Constant(''))();
  TextColumn get recordedOutcome => text().withDefault(const Constant(''))();
  TextColumn get swappedFromTitle => text().nullable()();
  TextColumn get swapReason => text().nullable()();
  TextColumn get skipReason => text().nullable()();
  TextColumn get skipNotes => text().nullable()();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

class RoutineActionLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  IntColumn get routineId => integer().nullable()();
  TextColumn get targetKind =>
      text()(); // 'routine' | 'workout' | 'meal' | 'hydration'
  TextColumn get actionType =>
      text()(); // 'status' | 'swap' | 'skip' | 'reschedule'
  TextColumn get fromTitle => text()();
  TextColumn get toTitle => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get painArea => text().nullable()();
  TextColumn get followUp =>
      text().nullable()(); // 'reschedule' | 'swap' | 'skip_today'
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class RoutineTemplates extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get workdayMode => text()();
  TextColumn get itemsJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class HydrationLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  IntColumn get amountMl => integer()();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();
}

class SleepLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  DateTimeColumn get bedTime => dateTime()();
  DateTimeColumn get wakeTime => dateTime()();
  IntColumn get durationMinutes => integer()();
  IntColumn get qualityScore => integer()(); // 1..5
  TextColumn get notes => text().withDefault(const Constant(''))();
}

class BodyMeasurements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  IntColumn get weightKgX10 => integer().nullable()();
  IntColumn get heightCmX10 => integer().nullable()();
  IntColumn get waistCmX10 => integer().nullable()();
  IntColumn get chestCmX10 => integer().nullable()();
  IntColumn get armCmX10 => integer().nullable()();
  IntColumn get thighCmX10 => integer().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get dataSource =>
      text().withDefault(const Constant('user_entered'))();
  DateTimeColumn get recordedAt => dateTime().withDefault(currentDateAndTime)();
}

class RecommendationLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()();
  TextColumn get kind =>
      text()(); // 'nutrition' | 'workout' | 'routine' | 'tdee_calibration'
  TextColumn get title => text()();
  TextColumn get reason => text()();
  TextColumn get dataUsed => text()();
  TextColumn get targetComparison => text()();
  IntColumn get priority => integer().withDefault(const Constant(1))();
  IntColumn get estimatedDurationMinutes => integer().nullable()();
  TextColumn get status => text().withDefault(
      const Constant('pending'))(); // 'pending' | 'accepted' | 'dismissed'
  TextColumn get alternativesJson => text().withDefault(const Constant('[]'))();
  TextColumn get evaluationOutcome => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class InAppNotifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get notificationId => integer().unique()();
  IntColumn get routineId => integer().nullable()();
  TextColumn get dateKey => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  DateTimeColumn get scheduledAt => dateTime()();
  BoolColumn get isCanceled => boolean().withDefault(const Constant(false))();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ConsentRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get consentType =>
      text()(); // 'health_disclaimer' | 'ai_data_sharing'
  TextColumn get version => text()();
  BoolColumn get accepted => boolean()();
  DateTimeColumn get acceptedAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [
  UserProfiles,
  NutritionTargets,
  FoodItems,
  FoodPortions,
  FoodRecipes,
  FoodRecipeIngredients,
  FoodDiaryEntries,
  MealPlanEntries,
  Exercises,
  WorkoutSessions,
  WorkoutSets,
  DailyRoutines,
  RoutineActionLogs,
  RoutineTemplates,
  HydrationLogs,
  SleepLogs,
  BodyMeasurements,
  RecommendationLogs,
  InAppNotifications,
  ConsentRecords,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(foodItems, foodItems.isMyFood);
          await m.addColumn(foodItems, foodItems.confidenceLevel);
          await m.addColumn(foodItems, foodItems.notes);
          await m.addColumn(foodDiaryEntries, foodDiaryEntries.confidenceLevel);
          await m.addColumn(
              foodDiaryEntries, foodDiaryEntries.estimatedKcalMin);
          await m.addColumn(
              foodDiaryEntries, foodDiaryEntries.estimatedKcalMax);
          await m.addColumn(foodDiaryEntries, foodDiaryEntries.photoPath);
          await m.addColumn(foodDiaryEntries, foodDiaryEntries.notes);
          await m.addColumn(workoutSessions, workoutSessions.activityCategory);
          await m.addColumn(workoutSessions, workoutSessions.sportSlug);
          await m.addColumn(workoutSessions, workoutSessions.rpe);
        }
        if (from < 3) {
          await m.addColumn(mealPlanEntries, mealPlanEntries.plannedKcal);
          await m.addColumn(mealPlanEntries, mealPlanEntries.plannedProteinG);
          await m.addColumn(
              mealPlanEntries, mealPlanEntries.replacedFromFoodName);
          await m.addColumn(mealPlanEntries, mealPlanEntries.notes);
          await m.addColumn(exercises, exercises.isFavorite);
          await m.addColumn(dailyRoutines, dailyRoutines.description);
          await m.addColumn(dailyRoutines, dailyRoutines.purpose);
          await m.addColumn(dailyRoutines, dailyRoutines.recordedOutcome);
          await m.addColumn(dailyRoutines, dailyRoutines.swappedFromTitle);
          await m.addColumn(dailyRoutines, dailyRoutines.swapReason);
          await m.addColumn(dailyRoutines, dailyRoutines.skipReason);
          await m.addColumn(dailyRoutines, dailyRoutines.skipNotes);
          await m.addColumn(dailyRoutines, dailyRoutines.isCustom);
          await m.createTable(routineActionLogs);
          await m.createTable(routineTemplates);
        }
        if (from < 4) {
          await m.addColumn(nutritionTargets, nutritionTargets.targetSource);
          await m.addColumn(
              nutritionTargets, nutritionTargets.effectiveDateKey);
          await m.addColumn(nutritionTargets, nutritionTargets.scope);
          await m.addColumn(
              nutritionTargets, nutritionTargets.carbsAutoFromRemainder);
          await m.addColumn(
              nutritionTargets, nutritionTargets.fatAutoFromRemainder);
          await m.createTable(inAppNotifications);
        }
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }
}

LazyDatabase _openConnection() => openDatabaseConnection();
