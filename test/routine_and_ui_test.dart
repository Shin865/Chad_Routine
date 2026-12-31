import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart' as sql;
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/core/database/database_provider.dart';
import 'package:chad_routine/features/dashboard/presentation/home_dashboard_screen.dart';
import 'package:chad_routine/core/utils/formatters.dart';
import 'package:chad_routine/features/nutrition/data/food_repository.dart';
import 'package:chad_routine/features/nutrition/data/food_seed_service.dart';
import 'package:chad_routine/features/nutrition/data/meal_planner_repository.dart';
import 'package:chad_routine/features/nutrition/domain/nutrition_calculator_service.dart';
import 'package:chad_routine/features/onboarding_profile/data/profile_repository.dart';
import 'package:chad_routine/features/routine/data/routine_repository.dart';
import 'package:chad_routine/features/workout/data/exercise_seed_service.dart';
import 'package:chad_routine/features/workout/data/workout_repository.dart';
import 'package:chad_routine/features/workout/domain/workout_planner_service.dart';
import 'package:chad_routine/features/workout/presentation/workout_screen.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  test(
      'Bagian 2 & 3: Rutinitas deskripsi jelas, swap asal->pengganti, skip alasan wajib & aturan deterministik',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = RoutineRepository(db);

    await repo.ensureDefaultRoutineForDate('2026-12-21', 'normal');
    final routines = await repo.watchRoutinesForDate('2026-12-21').first;
    expect(routines.length, greaterThanOrEqualTo(6));
    for (final r in routines) {
      expect(r.description, isNotEmpty);
      expect(r.status, 'planned');
    }

    // Swap workout routine
    final workoutItem = routines.firstWhere((r) => r.category == 'workout');
    final alts = RoutineRepository.alternativesFor(workoutItem);
    expect(alts, isNotEmpty);
    await repo.swapRoutine(
      original: workoutItem,
      replacement: alts.first,
      reason: 'Waktu terbatas',
    );
    final afterSwap = await repo.watchRoutinesForDate('2026-12-21').first;
    final swapped = afterSwap.firstWhere((r) => r.id == workoutItem.id);
    expect(swapped.swappedFromTitle, workoutItem.title);
    expect(swapped.title, alts.first.title);

    // Save template per mode & load on new date
    await repo.saveTemplateForMode('office', afterSwap);
    await repo.ensureDefaultRoutineForDate('2026-12-22', 'office');
    final nextDay = await repo.watchRoutinesForDate('2026-12-22').first;
    expect(nextDay.length, afterSwap.length);

    final todayKey = IdFormatters.dateKey(DateTime.now());
    // Skip dengan alasan nyeri -> rule keluarkan area nyeri
    final painAdvice = await repo.evaluateAndRecordSkip(
      dateKey: todayKey,
      routineId: swapped.id,
      targetKind: 'workout',
      itemTitle: swapped.title,
      reason: 'Nyeri/cedera',
      followUp: 'skip_today',
      painArea: 'bahu',
    );
    expect(painAdvice.shouldExcludePainArea, true);
    expect(painAdvice.shouldShowProfessionalReferral, true);

    // Repeated "Tidak nafsu makan/sudah kenyang" 3x -> arahan konsultasi, tanpa paksa kalori
    for (int i = 0; i < 3; i++) {
      final res = await repo.evaluateAndRecordSkip(
        dateKey: todayKey,
        targetKind: 'meal',
        itemTitle: 'Makan Malam',
        reason: 'Tidak nafsu makan/sudah kenyang',
        followUp: 'skip_today',
      );
      if (i == 2) {
        expect(res.repeatedPatternDetected, true);
        expect(res.shouldShowProfessionalReferral, true);
      }
    }

    final stats = await repo.watchWeeklySkipStats().first;
    expect(stats['Nyeri/cedera'], 1);
    expect(stats['Tidak nafsu makan/sudah kenyang'], 3);

    await db.close();
  });

  test(
      'Bagian 4: Ganti menu makan patuh alergi/anggaran, hitung selisih, dan konfirmasi actual tanpa hitung ganda',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await FoodSeedService(db).ensureSeeded();
    final foodRepo = FoodRepository(db);
    final plannerRepo = MealPlannerRepository(db);

    await plannerRepo.generatePlan(
      startDate: DateTime(2026, 12, 21),
      days: 1,
    );
    final plan = await plannerRepo.watchPlanForDate('2026-12-21').first;
    expect(plan, isNotEmpty);

    final firstItem = plan.first;
    final alts = await plannerRepo.suggestMenuAlternatives(
      original: firstItem,
      allergies: ['telur', 'susu'],
      maxBudgetIdr: 15000,
    );
    expect(alts, isNotEmpty);
    expect(alts.any((a) => a.food.name.toLowerCase().contains('telur')), false);

    // Swap menu
    await plannerRepo.swapMealPlanFood(
      firstItem.entry,
      alts.first.food,
      alts.first.grams,
      originalFoodName: firstItem.food.name,
    );
    final updatedPlan = await plannerRepo.watchPlanForDate('2026-12-21').first;
    final updatedItem =
        updatedPlan.firstWhere((e) => e.entry.id == firstItem.entry.id);
    expect(updatedItem.entry.replacedFromFoodName, firstItem.food.name);

    // Konfirmasi selesai -> buat 1 entri actual di Food Diary (panggil 2x tidak hitung ganda)
    await plannerRepo.confirmAndLogMealPlanItem(
      item: updatedItem,
      confirmedGrams: updatedItem.entry.grams,
      foodRepo: foodRepo,
    );
    final refreshed = (await plannerRepo.watchPlanForDate('2026-12-21').first)
        .firstWhere((e) => e.entry.id == firstItem.entry.id);
    await plannerRepo.confirmAndLogMealPlanItem(
      item: refreshed,
      confirmedGrams: refreshed.entry.grams,
      foodRepo: foodRepo,
    );
    final diary = await foodRepo.watchEntriesForDate('2026-12-21').first;
    expect(diary.length, 1);
    expect(diary.first.dataSource, 'actual');

    await db.close();
  });

  test(
      'Bagian 5: 10 kelompok otot >= 4 variasi, rotasi tidak monoton, filter & gerakan setara',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await ExerciseSeedService(db).ensureSeeded();
    final repo = WorkoutRepository(db);

    final all = await repo.getExercises();
    expect(all.length, greaterThanOrEqualTo(40));

    for (final m in WorkoutPlannerService.allMuscleGroups) {
      final count = all.where((e) => e.muscleGroup == m).length;
      expect(count, greaterThanOrEqualTo(4),
          reason: 'Otot $m kurang dari 4 variasi');
    }

    // Rotasi index 0 vs 1 menghasilkan variasi berbeda
    final planner = WorkoutPlannerService();
    final p0 = planner.buildSessionPlan(
        allExercises: all,
        workoutMode: 'home',
        isSessionB: false,
        rotationIndex: 0);
    final p1 = planner.buildSessionPlan(
        allExercises: all,
        workoutMode: 'home',
        isSessionB: false,
        rotationIndex: 1);
    expect(p0.items.first.exercise.id != p1.items.first.exercise.id, true);

    // Equivalent alternatives
    final equiv = await repo.getEquivalentAlternatives(p0.items.first.exercise);
    expect(equiv.length, greaterThanOrEqualTo(3));

    await db.close();
  });

  test('Migrasi DB Drift v2 -> v3 mempertahankan data lama tanpa kehilangan',
      () async {
    final tmpDir = await Directory.systemTemp.createTemp('chad_mig_v3_');
    final dbFile = File(p.join(tmpDir.path, 'legacy_v2.sqlite'));

    final raw = sql.sqlite3.open(dbFile.path);
    raw.execute('PRAGMA user_version = 2;');
    raw.execute('''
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
        "INSERT INTO daily_routines (date_key, title, category, scheduled_time) VALUES ('2026-12-20', 'Sarapan Lama', 'meal', '07:00');");
    raw.dispose();

    final db = AppDatabase.forTesting(NativeDatabase(dbFile));
    final routines = await db.select(db.dailyRoutines).get();
    expect(routines.length, 1);
    expect(routines.first.title, 'Sarapan Lama');
    expect(routines.first.description, ''); // kolom baru hasil migrasi v3

    await db.close();
    await tmpDir.delete(recursive: true);
  });

  testWidgets(
      'UI & Aksesibilitas: HomeDashboard & WorkoutScreen tanpa overflow pada textScale 1.3 + reduced motion',
      (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await FoodSeedService(db).ensureSeeded();
    await ExerciseSeedService(db).ensureSeeded();
    await ProfileRepository(db, NutritionCalculatorService())
        .saveProfileAndRecalculate(
      name: 'Andi',
      age: 26,
      sex: BiologicalSex.male,
      activityLevel: ActivityLevel.moderate,
      bodyConditionChoice: BodyConditionChoice.gainMuscle,
      weightKg: 65,
      heightCm: 172,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx).copyWith(
              textScaler: const TextScaler.linear(1.3),
              disableAnimations: true,
            ),
            child: child!,
          ),
          home: const HomeDashboardScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hari ini'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Garis hari'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Garis hari'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx).copyWith(
              textScaler: const TextScaler.linear(1.3),
              disableAnimations: true,
            ),
            child: child!,
          ),
          home: const WorkoutScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Gerakan (10 Otot)'));
    await tester.tap(find.text('Gerakan (10 Otot)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Dumbbell Overhead Press'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Dumbbell Overhead Press'), findsOneWidget);

    await db.close();
  });
}
