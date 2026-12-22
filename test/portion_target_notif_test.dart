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
import 'package:chad_routine/core/utils/formatters.dart';
import 'package:chad_routine/features/dashboard/presentation/home_dashboard_screen.dart';
import 'package:chad_routine/features/nutrition/data/food_repository.dart';
import 'package:chad_routine/features/nutrition/data/food_seed_service.dart';
import 'package:chad_routine/features/nutrition/domain/nutrition_calculator_service.dart';
import 'package:chad_routine/features/onboarding_profile/data/profile_repository.dart';
import 'package:chad_routine/features/routine/data/routine_notification_scheduler.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  test(
      'Bagian 1: Porsi tercatat, unknownProteinCount, snapshot edit, dan batas hari lokal',
      () async {
    // 1. Timezone normalization: UTC datetime dikonversi ke lokal sebelum format dateKey
    final localLate = DateTime(2026, 12, 22, 23, 30);
    expect(IdFormatters.dateKey(localLate.toUtc()), '2026-12-22');
    final localEarly = DateTime(2026, 12, 23, 0, 30);
    expect(IdFormatters.dateKey(localEarly.toUtc()), '2026-12-23');

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await FoodSeedService(db).ensureSeeded();
    final repo = FoodRepository(db);

    // Tambah Makanan Saya & log 100 g (protein 20.0 g, kcal 200)
    final myFoodId = await repo.addCustomFood(
      name: 'Ayam Panggang Rumah',
      category: 'protein_hewani',
      kcalPer100g: 200,
      proteinGX10Per100g: 200,
      carbsGX10Per100g: 0,
      fatGX10Per100g: 100,
      isMyFood: true,
    );
    final myFood = (await repo.searchFoods('Ayam Panggang Rumah')).first;
    await repo.logFoodEntry(
      dateKey: '2026-12-22',
      mealSlot: 'makan_siang',
      food: myFood,
      grams: 100,
    );

    // Log "Catat kalori saja" (protein = null / unknown)
    await repo.logOneTimeManualEntry(
      dateKey: '2026-12-22',
      mealSlot: 'snack_sore',
      name: 'Kopi Susu',
      grams: 200,
      kcal: 150,
      proteinGX10: null,
      confidenceLevel: 'low',
    );

    // Edit master makanan menjadi 400 kkal / 40 g protein ->
    // edit porsi entri diary lama ke 200 g harus pakai SNAPSHOT (400 kkal / 40 g, BUKAN 800 kkal / 80 g!)
    await repo.updateCustomFood(
      foodId: myFoodId,
      name: 'Ayam Panggang Baru',
      category: 'protein_hewani',
      state: 'cooked',
      kcalPer100g: 400,
      proteinGX10Per100g: 400,
      carbsGX10Per100g: 0,
      fatGX10Per100g: 200,
    );

    var entries = await repo.watchEntriesForDate('2026-12-22').first;
    final ayamEntry = entries.firstWhere((e) => e.foodId == myFoodId);
    await repo.updateDiaryEntryGrams(ayamEntry, 200);

    entries = await repo.watchEntriesForDate('2026-12-22').first;
    final summary = FoodRepository.aggregateEntries('2026-12-22', entries);
    expect(summary.portionCount, 2);
    expect(summary.totalKcal, 550); // 400 (snapshot x2) + 150
    expect(summary.proteinG,
        40); // 40 (snapshot x2); item unknown tidak jadi 0 diam-diam
    expect(summary.unknownProteinCount, 1);
    expect(summary.unknownProteinLabel, '1 item tanpa data protein');

    await db.close();
  });

  test(
      'Bagian 3: Target kalori & protein sendiri (tanpa berat/tinggi, hari ini saja, validasi & kembali otomatis)',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final profileRepo = ProfileRepository(db, NutritionCalculatorService());

    // Profil tanpa berat/tinggi (mode tanpa angka otomatis)
    await profileRepo.saveProfileAndRecalculate(
      name: 'Rina',
      age: 26,
      sex: BiologicalSex.female,
      activityLevel: ActivityLevel.moderate,
      bodyConditionChoice: BodyConditionChoice.maintain,
    );
    var t = await profileRepo.watchEffectiveTargetForDate('2026-12-22').first;
    expect(t!.isPortionOnlyMode, true);
    expect(t.targetSource, 'auto');

    // Simpan target sendiri "berlaku seterusnya" tanpa isi karbo/lemak -> dihitung dari sisa 4/4/9
    final resOngoing = await profileRepo.saveCustomTarget(
      targetKcal: 1800,
      proteinG: 110,
      scope: 'ongoing',
      dateKey: '2026-12-22',
    );
    expect(resOngoing.isValid, true);
    expect(resOngoing.carbsAutoFromRemainder, true);
    expect(resOngoing.fatAutoFromRemainder, true);

    t = await profileRepo.watchEffectiveTargetForDate('2026-12-22').first;
    expect(t!.targetSource, 'user_entered');
    expect(t.targetKcal, 1800);
    expect(t.proteinG, 110);

    // Simpan target "hari ini saja" di bawah batas aman 1200 -> valid dengan peringatan (tidak blokir keras)
    final resLow = await profileRepo.saveCustomTarget(
      targetKcal: 1100,
      proteinG: 90,
      scope: 'today_only',
      dateKey: '2026-12-22',
    );
    expect(resLow.isValid, true);
    expect(resLow.warnings, isNotEmpty);

    // Tanggal 22 pakai today_only (1100), tanggal 23 tetap pakai ongoing (1800)
    final tToday =
        await profileRepo.watchEffectiveTargetForDate('2026-12-22').first;
    final tTomorrow =
        await profileRepo.watchEffectiveTargetForDate('2026-12-23').first;
    expect(tToday!.targetKcal, 1100);
    expect(tTomorrow!.targetKcal, 1800);

    // Kembali ke otomatis -> snapshot baru targetSource='auto'
    await profileRepo.revertToAutoTarget();
    final tReverted =
        await profileRepo.watchEffectiveTargetForDate('2026-12-23').first;
    expect(tReverted!.targetSource, 'auto');

    // Validasi blokir untuk usia < 18
    await profileRepo.saveProfileAndRecalculate(
      name: 'Remaja',
      age: 16,
      sex: BiologicalSex.male,
      activityLevel: ActivityLevel.moderate,
    );
    final blocked = await profileRepo.saveCustomTarget(
      targetKcal: 2000,
      proteinG: 100,
      scope: 'ongoing',
      dateKey: '2026-12-22',
    );
    expect(blocked.isValid, false);
    expect(blocked.requiresProfessionalReferral, true);

    await db.close();
  });

  test(
      'Bagian 4: Notifikasi 5 menit sebelum rutinitas, ID deterministik, skip waktu lewat, jendela bergulir',
      () {
    final now = DateTime(2026, 12, 22, 11, 50);

    // Makan siang 12:00 - 5 menit = 11:55 (> now) -> terjadwal
    final fire = RoutineNotificationScheduler.computeFireTimeLocal(
      dateKey: '2026-12-22',
      scheduledTime: '12:00',
      leadMinutes: 5,
      nowLocal: now,
    );
    expect(fire, DateTime(2026, 12, 22, 11, 55));

    // Sarapan 07:00 sudah lewat -> null
    final past = RoutineNotificationScheduler.computeFireTimeLocal(
      dateKey: '2026-12-22',
      scheduledTime: '07:00',
      leadMinutes: 5,
      nowLocal: now,
    );
    expect(past, isNull);

    // ID deterministik & unik per item+tanggal
    final idA = RoutineNotificationScheduler.deterministicId('2026-12-22', 1);
    final idB = RoutineNotificationScheduler.deterministicId('2026-12-22', 1);
    final idC = RoutineNotificationScheduler.deterministicId('2026-12-23', 1);
    expect(idA, idB);
    expect(idA != idC, true);

    final routines = [
      const DailyRoutine(
        id: 1,
        dateKey: '2026-12-22',
        title: 'Makan siang',
        category: 'meal',
        scheduledTime: '12:00',
        durationMinutes: 30,
        status: 'planned',
        workdayMode: 'normal',
        description: 'Nasi, ayam, sayur',
        purpose: '',
        recordedOutcome: '',
        isCustom: false,
        notes: '',
      ),
      const DailyRoutine(
        id: 2,
        dateKey: '2026-12-22',
        title: 'Latihan selesai',
        category: 'workout',
        scheduledTime: '17:00',
        durationMinutes: 40,
        status: 'completed',
        workdayMode: 'normal',
        description: '',
        purpose: '',
        recordedOutcome: '',
        isCustom: false,
        notes: '',
      ),
    ];

    final plans = RoutineNotificationScheduler.buildRollingPlans(
      routines: routines,
      leadMinutes: 5,
      nowLocal: now,
      mealSummaryByRoutineKey: {
        '2026-12-22_1': 'Nasi, ayam, sayur (±620 kkal)'
      },
    );
    expect(plans.length, 1);
    expect(plans.first.title, 'Makan siang 12.00, 5 menit lagi');
    expect(plans.first.body, contains('±620 kkal'));
  });

  test(
      'Migrasi DB Drift v3 -> v4 menambahkan kolom custom target & tabel in_app_notifications',
      () async {
    final tmpDir = await Directory.systemTemp.createTemp('chad_mig_v4_');
    final dbFile = File(p.join(tmpDir.path, 'legacy_v3.sqlite'));

    final raw = sql.sqlite3.open(dbFile.path);
    raw.execute('PRAGMA user_version = 3;');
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
    ''');
    raw.execute(
        "INSERT INTO user_profiles (name, age, biological_sex, activity_level, goal_type) VALUES ('Sari', 27, 'female', 'light', 'maintenance');");
    raw.execute(
        "INSERT INTO nutrition_targets (profile_id, target_kcal, protein_g, hydration_ml, formula_version, source_note) VALUES (1, 1750, 90, 2100, 'v1.0.0', 'auto');");
    raw.dispose();

    final db = AppDatabase.forTesting(NativeDatabase(dbFile));
    final targets = await db.select(db.nutritionTargets).get();
    expect(targets.length, 1);
    expect(targets.first.targetKcal, 1750);
    expect(targets.first.targetSource, 'auto'); // kolom baru v4
    expect(await db.select(db.inAppNotifications).get(), isEmpty);

    await db.close();
    await tmpDir.delete(recursive: true);
  });

  testWidgets(
      'Widget test: HomeDashboard menampilkan Porsi tercatat & langsung ter-refresh setelah catat makan',
      (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await FoodSeedService(db).ensureSeeded();
    await ProfileRepository(db, NutritionCalculatorService())
        .saveProfileAndRecalculate(
      name: 'Budi',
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
        child: const MaterialApp(home: HomeDashboardScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Porsi tercatat'), findsOneWidget);
    expect(find.text('0 porsi'), findsOneWidget);

    // Tambah makan ke database -> stream harus otomatis memperbarui Dashboard tanpa restart!
    final foodRepo = FoodRepository(db);
    final ayam = (await foodRepo.searchFoods('Dada Ayam')).first;
    await foodRepo.logFoodEntry(
      dateKey: IdFormatters.dateKey(DateTime.now()),
      mealSlot: 'makan_siang',
      food: ayam,
      grams: 100,
    );
    await tester.pumpAndSettle();

    expect(find.text('1 porsi'), findsOneWidget);
    await db.close();
  });
}
