import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart' as sql;
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/features/workout/data/exercise_seed_service.dart';
import 'package:chad_routine/features/workout/data/workout_repository.dart';
import 'package:chad_routine/features/workout/domain/gym_recommendation_service.dart';
import 'package:chad_routine/features/workout/domain/sport_options_service.dart';

void main() {
  test(
      'Bagian 4: Rekomendasi Gym deterministik (peralatan, compound first, recovery 48h, nyeri, durasi)',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await ExerciseSeedService(db).ensureSeeded();
    final repo = WorkoutRepository(db);
    final allEx = await repo.getExercises();

    final plan = GymRecommendationService().recommendToday(
      allExercises: allEx,
      availableEquipments: {'machine', 'dumbbell', 'bench'},
      isSessionB: false,
      availableMinutes: 30,
      recentMuscles48h: {'dada'}, // Dada baru dilatih <48 jam -> harus di-skip
      lastSleepDurationMinutes: 300, // <6 jam -> volume turun
      painArea: 'lutut',
      lastWeightKgX10ByExerciseId: {},
      bodyConditionChoice: 'gainMuscle',
    );

    expect(plan.recommendations, isNotEmpty);
    expect(plan.recommendations.length, lessThanOrEqualTo(4));
    expect(plan.recommendations.any((r) => r.exercise.muscleGroup == 'dada'),
        false);
    expect(plan.recommendations.first.isCompound, true);
    expect(plan.recommendations.first.initialLoadGuidance,
        contains('2–3 repetisi cadangan'));
    expect(plan.safetyAlerts.length, greaterThanOrEqualTo(3));

    await db.close();
  });

  test(
      'Bagian 5: Opsi Olahraga, Rekomendasi per tujuan/mode kerja, filter nyeri, log & progres WHO',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = WorkoutRepository(db);

    await repo.logSportActivitySession(
      dateKey: '2026-12-21',
      sportSlug: 'brisk_walk',
      activityCategory: 'cardio',
      durationMinutes: 45,
      rpe: 5,
    );
    await repo.logSportActivitySession(
      dateKey: '2026-12-21',
      sportSlug: 'strength_home',
      activityCategory: 'strength',
      durationMinutes: 35,
      rpe: 7,
    );

    final sessions = await repo.watchCompletedHistory().first;
    final weekly = SportOptionsService.calculateWeeklyProgress(sessions);
    expect(weekly.cardioMinutesThisWeek, 45);
    expect(weekly.strengthDaysThisWeek, 1);

    final recs = SportOptionsService.recommend(
      bodyConditionChoice: 'reduceFat',
      workdayMode: 'overtime',
      availableMinutes: 15,
      weeklyProgress: weekly,
      painArea: 'lutut',
    );
    expect(recs, isNotEmpty);
    expect(recs.any((r) => r.option.slug == 'office_micro'), true);
    expect(recs.any((r) => r.option.slug == 'light_jog'), false); // nyeri lutut

    await db.close();
  });

  test(
      'Migrasi Database Drift v1 ke v2 mempertahankan data lama tanpa kehilangan',
      () async {
    final tmpDir = await Directory.systemTemp.createTemp('chad_mig_test_');
    final dbFile = File(p.join(tmpDir.path, 'legacy_v1.sqlite'));

    // Buat database v1 mentah menggunakan sqlite3
    final raw = sql.sqlite3.open(dbFile.path);
    raw.execute('PRAGMA user_version = 1;');
    raw.execute('''
      CREATE TABLE user_profiles (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL DEFAULT 'Pengguna',
        age INTEGER NOT NULL,
        biological_sex TEXT NOT NULL,
        activity_level TEXT NOT NULL,
        body_condition_choice TEXT NULL,
        goal_type TEXT NOT NULL,
        weight_kg_x10 INTEGER NULL,
        height_cm_x10 INTEGER NULL,
        calorie_hidden_mode INTEGER NOT NULL DEFAULT 0,
        allergies_json TEXT NOT NULL DEFAULT '[]',
        medical_flags_json TEXT NOT NULL DEFAULT '[]',
        safety_restricted INTEGER NOT NULL DEFAULT 0,
        preferred_workout_mode TEXT NOT NULL DEFAULT 'home',
        workday_mode TEXT NOT NULL DEFAULT 'normal',
        updated_at INTEGER NOT NULL DEFAULT 0
      );
      CREATE TABLE food_items (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        alt_names TEXT NOT NULL DEFAULT '',
        category TEXT NOT NULL,
        state TEXT NOT NULL DEFAULT 'cooked',
        kcal_per_100g INTEGER NULL,
        protein_g_x10_per_100g INTEGER NULL,
        carbs_g_x10_per_100g INTEGER NULL,
        fat_g_x10_per_100g INTEGER NULL,
        fiber_g_x10_per_100g INTEGER NULL,
        sodium_mg_per_100g INTEGER NULL,
        data_source TEXT NOT NULL,
        source_detail TEXT NOT NULL,
        completeness_score INTEGER NOT NULL DEFAULT 100,
        estimated_price_idr_per_100g INTEGER NULL,
        prep_time_minutes INTEGER NOT NULL DEFAULT 10,
        no_cook INTEGER NOT NULL DEFAULT 0,
        allergen_tags_json TEXT NOT NULL DEFAULT '[]',
        is_favorite INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL DEFAULT 0
      );
      CREATE TABLE food_diary_entries (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        date_key TEXT NOT NULL,
        meal_slot TEXT NOT NULL,
        food_id INTEGER NULL,
        recipe_id INTEGER NULL,
        food_name_snapshot TEXT NOT NULL,
        grams INTEGER NOT NULL,
        kcal INTEGER NULL,
        protein_g_x10 INTEGER NULL,
        carbs_g_x10 INTEGER NULL,
        fat_g_x10 INTEGER NULL,
        fiber_g_x10 INTEGER NULL,
        has_unknown_nutrients INTEGER NOT NULL DEFAULT 0,
        data_source TEXT NOT NULL,
        logged_at INTEGER NOT NULL DEFAULT 0
      );
      CREATE TABLE workout_sessions (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        date_key TEXT NOT NULL,
        program_type TEXT NOT NULL,
        status TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL DEFAULT 0,
        pain_reported INTEGER NOT NULL DEFAULT 0,
        pain_area TEXT NULL,
        notes TEXT NOT NULL DEFAULT '',
        started_at INTEGER NOT NULL DEFAULT 0,
        completed_at INTEGER NULL
      );
      CREATE TABLE meal_plan_entries (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        date_key TEXT NOT NULL,
        meal_slot TEXT NOT NULL,
        food_id INTEGER NOT NULL,
        grams INTEGER NOT NULL,
        estimated_cost_idr INTEGER NULL,
        is_completed INTEGER NOT NULL DEFAULT 0
      );
      CREATE TABLE exercises (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        slug TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        muscle_group TEXT NOT NULL,
        secondary_muscles TEXT NOT NULL DEFAULT '',
        mode TEXT NOT NULL,
        equipment TEXT NOT NULL,
        level TEXT NOT NULL DEFAULT 'beginner',
        steps_json TEXT NOT NULL,
        common_mistakes TEXT NOT NULL,
        safety_warning TEXT NOT NULL,
        alternatives_json TEXT NOT NULL DEFAULT '[]',
        start_image_asset TEXT NULL,
        end_image_asset TEXT NULL,
        image_accessibility_desc TEXT NOT NULL,
        has_full_media INTEGER NOT NULL DEFAULT 1
      );
      CREATE TABLE nutrition_targets (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        profile_id INTEGER NOT NULL,
        target_kcal INTEGER NULL,
        protein_g INTEGER NULL,
        carbs_g INTEGER NULL,
        fat_g INTEGER NULL,
        fiber_g INTEGER NULL,
        hydration_ml INTEGER NOT NULL,
        bmr_kcal INTEGER NULL,
        tdee_kcal INTEGER NULL,
        formula_version TEXT NOT NULL,
        source_note TEXT NOT NULL,
        is_portion_only_mode INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL DEFAULT 0
      );
      CREATE TABLE daily_routines (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        date_key TEXT NOT NULL,
        title TEXT NOT NULL,
        category TEXT NOT NULL,
        scheduled_time TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL DEFAULT 15,
        status TEXT NOT NULL DEFAULT 'planned',
        workday_mode TEXT NOT NULL DEFAULT 'normal',
        notes TEXT NOT NULL DEFAULT ''
      );
    ''');
    raw.execute(
        "INSERT INTO user_profiles (name, age, biological_sex, activity_level, goal_type) VALUES ('Budi', 28, 'male', 'moderate', 'muscle_gain');");
    raw.execute(
        "INSERT INTO food_diary_entries (date_key, meal_slot, food_name_snapshot, grams, kcal, data_source) VALUES ('2026-12-20', 'sarapan', 'Nasi Putih', 150, 195, 'estimated');");
    raw.dispose();

    // Buka dengan AppDatabase v2
    final migratedDb = AppDatabase.forTesting(NativeDatabase(dbFile));
    final profiles = await migratedDb.select(migratedDb.userProfiles).get();
    final diary = await migratedDb.select(migratedDb.foodDiaryEntries).get();
    expect(profiles.length, 1);
    expect(profiles.first.name, 'Budi');
    expect(diary.length, 1);
    expect(diary.first.kcal, 195);
    expect(diary.first.confidenceLevel, 'medium'); // kolom baru hasil migrasi

    await migratedDb.close();
    await tmpDir.delete(recursive: true);
  });
}
