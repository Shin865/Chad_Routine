import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/features/nutrition/data/food_repository.dart';
import 'package:chad_routine/features/nutrition/data/food_seed_service.dart';
import 'package:chad_routine/features/nutrition/domain/food_recommendation_service.dart';
import 'package:chad_routine/features/nutrition/domain/nutrition_calculator_service.dart';
import 'package:chad_routine/features/onboarding_profile/data/profile_repository.dart';

void main() {
  late AppDatabase db;
  late FoodSeedService seeder;
  late FoodRepository foodRepo;
  late ProfileRepository profileRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    seeder = FoodSeedService(db);
    foodRepo = FoodRepository(db);
    profileRepo = ProfileRepository(db, NutritionCalculatorService());
    await seeder.ensureSeeded();
  });

  tearDown(() async {
    await db.close();
  });

  test(
      'Seed, unknown vs 0, CSV import, CRUD diary & target change preserves history',
      () async {
    // Pastikan tempe punya fiber = null (unknown), bukan 0
    final tempeList = await foodRepo.searchFoods('Tempe');
    expect(tempeList, isNotEmpty);
    expect(tempeList.first.fiberGX10Per100g, isNull);

    // Impor CSV dengan kolom kosong -> harus null
    final imported = await seeder.importFromCsv(
      'name,alt_names,category,state,kcal_per_100g,protein_g_per_100g,carbs_g_per_100g,fat_g_per_100g,fiber_g_per_100g,sodium_mg_per_100g,serving_name,serving_grams,source_label\n'
      'Lele Goreng,lele,protein_hewani,cooked,240,17.5,2.0,18.0,,,ekor,85,TKPI Lokal',
    );
    expect(imported, 1);
    final lele = (await foodRepo.searchFoods('Lele')).first;
    expect(lele.fiberGX10Per100g, isNull);

    // Log diary -> agregasi -> edit -> hapus
    final ayam = (await foodRepo.searchFoods('Dada Ayam')).first;
    await foodRepo.logFoodEntry(
      dateKey: '2026-12-21',
      mealSlot: 'makan_siang',
      food: ayam,
      grams: 100,
    );
    var entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    var summary = FoodRepository.aggregateEntries('2026-12-21', entries);
    expect(summary.totalKcal, 165);
    expect(summary.proteinG, 31);

    // Ubah gramasi ke 200 g -> tidak hitung ganda
    await foodRepo.updateDiaryEntryGrams(entries.first, 200);
    entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    summary = FoodRepository.aggregateEntries('2026-12-21', entries);
    expect(summary.totalKcal, 330);
    expect(summary.proteinG, 62);

    // Ubah target profil -> riwayat diary tidak berubah & riwayat target bertambah
    await profileRepo.saveProfileAndRecalculate(
      age: 25,
      sex: BiologicalSex.male,
      activityLevel: ActivityLevel.moderate,
      bodyConditionChoice: BodyConditionChoice.gainMuscle,
      weightKg: 65,
      heightCm: 172,
    );
    await profileRepo.saveProfileAndRecalculate(
      age: 25,
      sex: BiologicalSex.male,
      activityLevel: ActivityLevel.moderate,
      bodyConditionChoice: BodyConditionChoice.reduceFat,
      weightKg: 65,
      heightCm: 172,
    );
    final targetHistory = await profileRepo.getTargetHistory();
    expect(targetHistory.length, 2);
    entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    expect(entries.length, 1);
    expect(entries.first.kcal, 330);

    // Hapus entri
    await foodRepo.deleteDiaryEntry(entries.first);
    entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    expect(entries, isEmpty);
  });

  test('Resep multi-bahan membagi nutrisi per porsi dengan benar', () async {
    final nasi = (await foodRepo.searchFoods('Nasi Putih')).first;
    final ayam = (await foodRepo.searchFoods('Dada Ayam')).first;
    // 200g nasi (260 kcal) + 200g ayam (330 kcal) = 590 kcal / 2 porsi = 295 kcal
    await foodRepo.createRecipeAndLog(
      recipeName: 'Rice Bowl',
      servings: 2,
      ingredients: [(nasi, 200), (ayam, 200)],
      dateKey: '2026-12-21',
      mealSlot: 'makan_malam',
    );
    final entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    expect(entries.length, 1);
    expect(entries.first.kcal, 295);
  });

  test(
      'Rekomendasi deterministik: alergi, anggaran, kalori kecil vs protein besar, tanpa kandidat',
      () async {
    final foods = await foodRepo.searchFoods('');
    final recService = FoodRecommendationService();

    // Alergi telur & susu harus memfilter Telur, Putih Telur, dan Susu
    final resAllergy = recService.recommend(
      allFoods: foods,
      defaultServingGramsByFoodId: {for (final f in foods) f.id: 100},
      target: null,
      summary: FoodRepository.aggregateEntries('2026-12-21', []),
      calorieHiddenMode: false,
      allergies: ['telur', 'susu'],
    );
    expect(
      resAllergy.alternatives
          .any((a) => a.food.name.toLowerCase().contains('telur')),
      false,
    );

    // Kasus kalori sisa kecil (<200) vs protein kurang banyak (>=20g)
    final target = NutritionTarget(
      id: 1,
      profileId: 1,
      targetKcal: 2000,
      proteinG: 120,
      carbsG: 220,
      fatG: 60,
      fiberG: 28,
      hydrationMl: 2400,
      bmrKcal: 1600,
      tdeeKcal: 2000,
      formulaVersion: 'v1.0.0',
      sourceNote: 'test',
      isPortionOnlyMode: false,
      targetSource: 'auto',
      scope: 'ongoing',
      carbsAutoFromRemainder: false,
      fatAutoFromRemainder: false,
      createdAt: DateTime.now(),
    );
    const summary = DailyNutritionSummary(
      dateKey: '2026-12-21',
      hasAnyLog: true,
      totalKcal: 1850, // sisa 150 kkal
      totalProteinGX10: 800, // 80 g -> sisa 40 g
      totalCarbsGX10: 2000,
      totalFatGX10: 550,
      totalFiberGX10: 200,
      entryCount: 3,
    );

    final resCompromise = recService.recommend(
      allFoods: foods,
      defaultServingGramsByFoodId: {for (final f in foods) f.id: 100},
      target: target,
      summary: summary,
      calorieHiddenMode: false,
    );
    expect(resCompromise.compromiseNote, isNotNull);
    expect(resCompromise.alternatives.length, greaterThanOrEqualTo(3));

    // Kasus tanpa kandidat valid (budget Rp 100)
    final resEmpty = recService.recommend(
      allFoods: foods,
      defaultServingGramsByFoodId: {for (final f in foods) f.id: 100},
      target: target,
      summary: summary,
      calorieHiddenMode: false,
      maxBudgetIdr: 100,
    );
    expect(resEmpty.alternatives, isEmpty);
    expect(resEmpty.statusMessage, isNotNull);
  });
}
