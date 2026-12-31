import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/features/nutrition/data/food_repository.dart';
import 'package:chad_routine/features/nutrition/data/food_seed_service.dart';

void main() {
  late AppDatabase db;
  late FoodRepository foodRepo;
  late FoodSeedService seeder;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    foodRepo = FoodRepository(db);
    seeder = FoodSeedService(db);
    await seeder.ensureSeeded();
  });

  tearDown(() async {
    await db.close();
  });

  test(
      'Bagian 2: Validasi, Makanan Saya CRUD, snapshot riwayat aman, dan Catat kalori saja',
      () async {
    // Validasi negatif & mismatch
    final neg = FoodRepository.validateCustomFood(
      name: 'Test',
      referenceGrams: 100,
      kcalForPortion: -10,
    );
    expect(neg.isValid, false);

    final mismatch = FoodRepository.validateCustomFood(
      name: 'Test',
      referenceGrams: 100,
      kcalForPortion: 500,
      proteinGForPortion: 10,
      carbsGForPortion: 10,
      fatGForPortion: 5, // 40+40+45 = 125 vs 500
    );
    expect(mismatch.isValid, true);
    expect(mismatch.macroMismatchWarning, isNotNull);

    // Tambah ke Makanan Saya (fiber kosong -> null/unknown)
    final id = await foodRepo.addCustomFood(
      name: 'Ayam Bakar Buatan Sendiri',
      category: 'protein_hewani',
      kcalPer100g: 180,
      proteinGX10Per100g: 250,
      carbsGX10Per100g: 20,
      fatGX10Per100g: 80,
      fiberGX10Per100g: null,
      isMyFood: true,
    );

    final myFoods = await foodRepo.searchFoods('', myFoodsOnly: true);
    expect(myFoods.length, 1);
    expect(myFoods.first.fiberGX10Per100g, isNull);

    // Log ke diary
    await foodRepo.logFoodEntry(
      dateKey: '2026-12-21',
      mealSlot: 'makan_siang',
      food: myFoods.first,
      grams: 100,
    );

    // Edit Makanan Saya -> riwayat diary lama tetap 180 kkal (snapshot)
    await foodRepo.updateCustomFood(
      foodId: id,
      name: 'Ayam Bakar Baru',
      category: 'protein_hewani',
      state: 'cooked',
      kcalPer100g: 250,
      proteinGX10Per100g: 250,
      carbsGX10Per100g: 20,
      fatGX10Per100g: 120,
    );

    // Catat kalori saja -> user_entered & confidence low
    await foodRepo.logOneTimeManualEntry(
      dateKey: '2026-12-21',
      mealSlot: 'snack_sore',
      name: 'Kue Basah',
      grams: 80,
      kcal: 200,
      confidenceLevel: 'low',
    );

    final entries = await foodRepo.watchEntriesForDate('2026-12-21').first;
    expect(entries.length, 2);
    expect(entries[0].kcal, 180); // Snapshot tidak berubah
    expect(entries[1].dataSource, 'user_entered');
    expect(entries[1].confidenceLevel, 'low');

    final summary = FoodRepository.aggregateEntries('2026-12-21', entries);
    expect(summary.totalKcal, 380);
    expect(summary.hasUnknownFiber, true);

    // Hapus dari Makanan Saya
    await foodRepo.deleteCustomFood(id);
    expect(await foodRepo.searchFoods('', myFoodsOnly: true), isEmpty);
  });
}
