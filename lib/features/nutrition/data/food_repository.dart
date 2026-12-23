import 'dart:io';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import 'food_seed_service.dart';

class DailyNutritionSummary {
  final String dateKey;
  final bool hasAnyLog;
  final int totalKcal;
  final int totalProteinGX10;
  final int totalCarbsGX10;
  final int totalFatGX10;
  final int totalFiberGX10;
  final int unknownKcalCount;
  final int unknownProteinCount;
  final int unknownCarbsCount;
  final int unknownFatCount;
  final int unknownFiberCount;
  final int entryCount;

  const DailyNutritionSummary({
    required this.dateKey,
    required this.hasAnyLog,
    required this.totalKcal,
    required this.totalProteinGX10,
    required this.totalCarbsGX10,
    required this.totalFatGX10,
    required this.totalFiberGX10,
    this.unknownKcalCount = 0,
    this.unknownProteinCount = 0,
    this.unknownCarbsCount = 0,
    this.unknownFatCount = 0,
    this.unknownFiberCount = 0,
    required this.entryCount,
  });

  /// Alias konsisten untuk "Porsi tercatat" = jumlah entri/porsi makanan hari ini.
  int get portionCount => entryCount;

  bool get hasUnknownKcal => unknownKcalCount > 0;
  bool get hasUnknownProtein => unknownProteinCount > 0;
  bool get hasUnknownFiber => unknownFiberCount > 0;

  int get proteinG => (totalProteinGX10 / 10.0).round();
  int get carbsG => (totalCarbsGX10 / 10.0).round();
  int get fatG => (totalFatGX10 / 10.0).round();
  int get fiberG => (totalFiberGX10 / 10.0).round();

  String? get unknownProteinLabel => unknownProteinCount > 0
      ? '$unknownProteinCount item tanpa data protein'
      : null;
}

class CustomFoodValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? macroMismatchWarning;
  final int? resolvedKcalPer100g;

  const CustomFoodValidationResult({
    required this.isValid,
    this.errorMessage,
    this.macroMismatchWarning,
    this.resolvedKcalPer100g,
  });
}

class FoodRepository {
  final AppDatabase _db;
  FoodRepository(this._db);

  static CustomFoodValidationResult validateCustomFood({
    required String name,
    required int referenceGrams,
    int? kcalForPortion,
    double? proteinGForPortion,
    double? carbsGForPortion,
    double? fatGForPortion,
    double? fiberGForPortion,
  }) {
    if (name.trim().isEmpty) {
      return const CustomFoodValidationResult(
        isValid: false,
        errorMessage: 'Nama makanan wajib diisi.',
      );
    }
    if (referenceGrams <= 0 || referenceGrams > 5000) {
      return const CustomFoodValidationResult(
        isValid: false,
        errorMessage: 'Berat porsi referensi harus antara 1–5000 gram.',
      );
    }
    final nums = [
      kcalForPortion?.toDouble(),
      proteinGForPortion,
      carbsGForPortion,
      fatGForPortion,
      fiberGForPortion,
    ];
    for (final v in nums) {
      if (v != null && v < 0) {
        return const CustomFoodValidationResult(
          isValid: false,
          errorMessage: 'Nilai nutrisi tidak boleh negatif.',
        );
      }
    }

    final hasAllMacros = proteinGForPortion != null &&
        carbsGForPortion != null &&
        fatGForPortion != null;
    if (kcalForPortion == null && !hasAllMacros) {
      return const CustomFoodValidationResult(
        isValid: false,
        errorMessage:
            'Isi minimal Kalori, atau isi lengkap Protein, Karbohidrat, dan Lemak.',
      );
    }

    final macroKcal = hasAllMacros
        ? (proteinGForPortion * 4 + carbsGForPortion * 4 + fatGForPortion * 9)
            .round()
        : null;

    String? warning;
    if (kcalForPortion != null && macroKcal != null) {
      final diff = (kcalForPortion - macroKcal).abs();
      final tolerance = (kcalForPortion * 0.25).clamp(35.0, 200.0);
      if (diff > tolerance) {
        warning =
            'Peringatan: Kalori ($kcalForPortion kkal) berbeda cukup jauh dari hitungan makro 4/4/9 ($macroKcal kkal). Periksa kembali label/ukuran.';
      }
    }

    final effectiveKcal = kcalForPortion ?? macroKcal!;
    final kcalPer100g = ((effectiveKcal * 100) / referenceGrams).round();
    if (kcalPer100g > 950) {
      return const CustomFoodValidationResult(
        isValid: false,
        errorMessage:
            'Kalori per 100g melebihi batas wajar (>950 kkal/100g). Periksa kembali berat atau kalori.',
      );
    }

    return CustomFoodValidationResult(
      isValid: true,
      macroMismatchWarning: warning,
      resolvedKcalPer100g: kcalPer100g,
    );
  }

  Future<List<FoodItem>> searchFoods(
    String query, {
    bool favoritesOnly = false,
    bool myFoodsOnly = false,
  }) async {
    final q = query.trim().toLowerCase();
    final all = await (_db.select(_db.foodItems)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isMyFood),
            (t) => OrderingTerm.desc(t.isFavorite),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();

    return all.where((f) {
      if (favoritesOnly && !f.isFavorite) return false;
      if (myFoodsOnly && !f.isMyFood) return false;
      if (q.isEmpty) return true;
      return f.name.toLowerCase().contains(q) ||
          f.altNames.toLowerCase().contains(q) ||
          f.category.toLowerCase().contains(q);
    }).toList();
  }

  Future<List<FoodPortion>> getPortionsForFood(int foodId) {
    return (_db.select(_db.foodPortions)..where((t) => t.foodId.equals(foodId)))
        .get();
  }

  Future<void> toggleFavorite(int foodId, bool isFav) async {
    await (_db.update(_db.foodItems)..where((t) => t.id.equals(foodId)))
        .write(FoodItemsCompanion(isFavorite: Value(isFav)));
  }

  Future<int> addCustomFood({
    required String name,
    required String category,
    String state = 'cooked',
    required int? kcalPer100g,
    required int? proteinGX10Per100g,
    required int? carbsGX10Per100g,
    required int? fatGX10Per100g,
    int? fiberGX10Per100g,
    int? priceIdrPer100g,
    String portionLabel = 'porsi',
    int portionGrams = 100,
    bool isMyFood = true,
    String confidenceLevel = 'medium',
    String notes = '',
  }) async {
    final foodId = await _db.into(_db.foodItems).insert(
          FoodItemsCompanion.insert(
            name: name.trim(),
            category: category,
            state: Value(state),
            kcalPer100g: Value(kcalPer100g),
            proteinGX10Per100g: Value(proteinGX10Per100g),
            carbsGX10Per100g: Value(carbsGX10Per100g),
            fatGX10Per100g: Value(fatGX10Per100g),
            fiberGX10Per100g: Value(fiberGX10Per100g),
            dataSource: 'user_entered',
            sourceDetail: 'Makanan sendiri (input pengguna)',
            completenessScore: Value(fiberGX10Per100g == null ? 75 : 100),
            estimatedPriceIdrPer100g: Value(priceIdrPer100g),
            isMyFood: Value(isMyFood),
            confidenceLevel: Value(confidenceLevel),
            notes: Value(notes),
          ),
        );
    await _db.into(_db.foodPortions).insert(
          FoodPortionsCompanion.insert(
            foodId: foodId,
            label: portionLabel.trim().isEmpty ? 'porsi' : portionLabel.trim(),
            grams: portionGrams > 0 ? portionGrams : 100,
            isEstimated: const Value(false),
          ),
        );
    return foodId;
  }

  /// Ubah makanan di "Makanan Saya". Riwayat diary lama tidak terpengaruh
  /// karena FoodDiaryEntries menyimpan snapshot nilai.
  Future<void> updateCustomFood({
    required int foodId,
    required String name,
    required String category,
    required String state,
    required int? kcalPer100g,
    required int? proteinGX10Per100g,
    required int? carbsGX10Per100g,
    required int? fatGX10Per100g,
    int? fiberGX10Per100g,
    String notes = '',
  }) async {
    await (_db.update(_db.foodItems)..where((t) => t.id.equals(foodId))).write(
      FoodItemsCompanion(
        name: Value(name.trim()),
        category: Value(category),
        state: Value(state),
        kcalPer100g: Value(kcalPer100g),
        proteinGX10Per100g: Value(proteinGX10Per100g),
        carbsGX10Per100g: Value(carbsGX10Per100g),
        fatGX10Per100g: Value(fatGX10Per100g),
        fiberGX10Per100g: Value(fiberGX10Per100g),
        notes: Value(notes),
      ),
    );
  }

  Future<void> deleteCustomFood(int foodId) async {
    await (_db.delete(_db.foodItems)..where((t) => t.id.equals(foodId))).go();
  }

  /// Konversi gramasi pangan ke nutrisi dengan mempertahankan NULL sebagai unknown.
  static int? scaleNutrient(int? per100g, int grams) {
    if (per100g == null) return null;
    return ((per100g * grams) / 100.0).round();
  }

  Future<int> logFoodEntry({
    required String dateKey,
    required String mealSlot,
    required FoodItem food,
    required int grams,
    String? overrideDataSource,
    String? overrideConfidenceLevel,
    int? estimatedKcalMin,
    int? estimatedKcalMax,
    String? photoPath,
    String notes = '',
  }) async {
    final kcal = scaleNutrient(food.kcalPer100g, grams);
    final prot = scaleNutrient(food.proteinGX10Per100g, grams);
    final carb = scaleNutrient(food.carbsGX10Per100g, grams);
    final fat = scaleNutrient(food.fatGX10Per100g, grams);
    final fiber = scaleNutrient(food.fiberGX10Per100g, grams);

    final hasUnknown = kcal == null ||
        prot == null ||
        carb == null ||
        fat == null ||
        fiber == null;

    return _db.into(_db.foodDiaryEntries).insert(
          FoodDiaryEntriesCompanion.insert(
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodId: Value(food.id),
            foodNameSnapshot: food.name,
            grams: grams,
            kcal: Value(kcal),
            proteinGX10: Value(prot),
            carbsGX10: Value(carb),
            fatGX10: Value(fat),
            fiberGX10: Value(fiber),
            hasUnknownNutrients: Value(hasUnknown),
            dataSource: overrideDataSource ?? food.dataSource,
            confidenceLevel:
                Value(overrideConfidenceLevel ?? food.confidenceLevel),
            estimatedKcalMin: Value(estimatedKcalMin),
            estimatedKcalMax: Value(estimatedKcalMax),
            photoPath: Value(photoPath),
            notes: Value(notes),
          ),
        );
  }

  /// Entri sekali pakai (tidak disimpan ke Makanan Saya) atau "Catat kalori saja".
  Future<int> logOneTimeManualEntry({
    required String dateKey,
    required String mealSlot,
    required String name,
    required int grams,
    required int? kcal,
    int? proteinGX10,
    int? carbsGX10,
    int? fatGX10,
    int? fiberGX10,
    String confidenceLevel = 'medium',
    String notes = '',
  }) async {
    final hasUnknown = kcal == null ||
        proteinGX10 == null ||
        carbsGX10 == null ||
        fatGX10 == null ||
        fiberGX10 == null;
    return _db.into(_db.foodDiaryEntries).insert(
          FoodDiaryEntriesCompanion.insert(
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodNameSnapshot: name.trim(),
            grams: grams,
            kcal: Value(kcal),
            proteinGX10: Value(proteinGX10),
            carbsGX10: Value(carbsGX10),
            fatGX10: Value(fatGX10),
            fiberGX10: Value(fiberGX10),
            hasUnknownNutrients: Value(hasUnknown),
            dataSource: 'user_entered',
            confidenceLevel: Value(confidenceLevel),
            notes: Value(notes),
          ),
        );
  }

  /// Mengubah gramasi entri diary selalu menggunakan SNAPSHOT nutrisi yang tersimpan
  /// pada entri diary tersebut, sehingga edit/hapus makanan master tidak merusak riwayat.
  Future<void> updateDiaryEntryGrams(FoodDiaryEntry entry, int newGrams) async {
    if (newGrams <= 0) return;
    final factor = entry.grams > 0 ? newGrams / entry.grams : 1.0;
    await (_db.update(_db.foodDiaryEntries)
          ..where((t) => t.id.equals(entry.id)))
        .write(FoodDiaryEntriesCompanion(
      grams: Value(newGrams),
      kcal: Value(entry.kcal != null ? (entry.kcal! * factor).round() : null),
      proteinGX10: Value(entry.proteinGX10 != null
          ? (entry.proteinGX10! * factor).round()
          : null),
      carbsGX10: Value(
          entry.carbsGX10 != null ? (entry.carbsGX10! * factor).round() : null),
      fatGX10: Value(
          entry.fatGX10 != null ? (entry.fatGX10! * factor).round() : null),
      fiberGX10: Value(
          entry.fiberGX10 != null ? (entry.fiberGX10! * factor).round() : null),
    ));
  }

  Future<void> deleteDiaryEntry(FoodDiaryEntry entry) async {
    if (!kIsWeb && entry.photoPath != null && entry.photoPath!.isNotEmpty) {
      final f = File(entry.photoPath!);
      if (await f.exists()) {
        await f.delete();
      }
    }
    await (_db.delete(_db.foodDiaryEntries)
          ..where((t) => t.id.equals(entry.id)))
        .go();
  }

  Future<int> copyDayEntries(String fromDateKey, String toDateKey) async {
    final source = await (_db.select(_db.foodDiaryEntries)
          ..where((t) => t.dateKey.equals(fromDateKey)))
        .get();
    for (final e in source) {
      await _db.into(_db.foodDiaryEntries).insert(
            FoodDiaryEntriesCompanion.insert(
              dateKey: toDateKey,
              mealSlot: e.mealSlot,
              foodId: Value(e.foodId),
              recipeId: Value(e.recipeId),
              foodNameSnapshot: e.foodNameSnapshot,
              grams: e.grams,
              kcal: Value(e.kcal),
              proteinGX10: Value(e.proteinGX10),
              carbsGX10: Value(e.carbsGX10),
              fatGX10: Value(e.fatGX10),
              fiberGX10: Value(e.fiberGX10),
              hasUnknownNutrients: Value(e.hasUnknownNutrients),
              dataSource: e.dataSource,
              confidenceLevel: Value(e.confidenceLevel),
              notes: Value(e.notes),
            ),
          );
    }
    return source.length;
  }

  Future<int> createRecipeAndLog({
    required String recipeName,
    required int servings,
    required List<(FoodItem food, int grams)> ingredients,
    required String dateKey,
    required String mealSlot,
  }) async {
    final safeServings = servings < 1 ? 1 : servings;
    final recipeId = await _db.into(_db.foodRecipes).insert(
          FoodRecipesCompanion.insert(
            name: recipeName,
            servings: Value(safeServings),
          ),
        );

    int totalGrams = 0;
    int? totalKcal = 0;
    int? totalProt = 0;
    int? totalCarb = 0;
    int? totalFat = 0;
    int? totalFiber = 0;

    for (final (food, g) in ingredients) {
      await _db.into(_db.foodRecipeIngredients).insert(
            FoodRecipeIngredientsCompanion.insert(
              recipeId: recipeId,
              foodId: food.id,
              grams: g,
            ),
          );
      totalGrams += g;
      final k = scaleNutrient(food.kcalPer100g, g);
      final p = scaleNutrient(food.proteinGX10Per100g, g);
      final c = scaleNutrient(food.carbsGX10Per100g, g);
      final f = scaleNutrient(food.fatGX10Per100g, g);
      final fb = scaleNutrient(food.fiberGX10Per100g, g);

      totalKcal = (totalKcal != null && k != null) ? totalKcal + k : null;
      totalProt = (totalProt != null && p != null) ? totalProt + p : null;
      totalCarb = (totalCarb != null && c != null) ? totalCarb + c : null;
      totalFat = (totalFat != null && f != null) ? totalFat + f : null;
      totalFiber = (totalFiber != null && fb != null) ? totalFiber + fb : null;
    }

    int? div(int? val) => val == null ? null : (val / safeServings).round();

    await _db.into(_db.foodDiaryEntries).insert(
          FoodDiaryEntriesCompanion.insert(
            dateKey: dateKey,
            mealSlot: mealSlot,
            recipeId: Value(recipeId),
            foodNameSnapshot: '$recipeName (1/$safeServings porsi)',
            grams: (totalGrams / safeServings).round(),
            kcal: Value(div(totalKcal)),
            proteinGX10: Value(div(totalProt)),
            carbsGX10: Value(div(totalCarb)),
            fatGX10: Value(div(totalFat)),
            fiberGX10: Value(div(totalFiber)),
            hasUnknownNutrients: Value(
                totalKcal == null || totalProt == null || totalFiber == null),
            dataSource: 'user_entered',
          ),
        );
    return recipeId;
  }

  Stream<List<FoodDiaryEntry>> watchEntriesForDate(String dateKey) {
    return (_db.select(_db.foodDiaryEntries)
          ..where((t) => t.dateKey.equals(dateKey))
          ..orderBy([(t) => OrderingTerm.asc(t.loggedAt)]))
        .watch();
  }

  static DailyNutritionSummary aggregateEntries(
      String dateKey, List<FoodDiaryEntry> entries) {
    int kcal = 0;
    int prot = 0;
    int carb = 0;
    int fat = 0;
    int fiber = 0;
    int unkKcal = 0;
    int unkProt = 0;
    int unkCarb = 0;
    int unkFat = 0;
    int unkFiber = 0;

    for (final e in entries) {
      if (e.kcal == null) {
        unkKcal++;
      } else {
        kcal += e.kcal!;
      }
      if (e.proteinGX10 == null) {
        unkProt++;
      } else {
        prot += e.proteinGX10!;
      }
      if (e.carbsGX10 == null) {
        unkCarb++;
      } else {
        carb += e.carbsGX10!;
      }
      if (e.fatGX10 == null) {
        unkFat++;
      } else {
        fat += e.fatGX10!;
      }
      if (e.fiberGX10 == null) {
        unkFiber++;
      } else {
        fiber += e.fiberGX10!;
      }
    }

    return DailyNutritionSummary(
      dateKey: dateKey,
      hasAnyLog: entries.isNotEmpty,
      totalKcal: kcal,
      totalProteinGX10: prot,
      totalCarbsGX10: carb,
      totalFatGX10: fat,
      totalFiberGX10: fiber,
      unknownKcalCount: unkKcal,
      unknownProteinCount: unkProt,
      unknownCarbsCount: unkCarb,
      unknownFatCount: unkFat,
      unknownFiberCount: unkFiber,
      entryCount: entries.length,
    );
  }
}

final foodSeedServiceProvider = Provider<FoodSeedService>((ref) {
  return FoodSeedService(ref.watch(appDatabaseProvider));
});

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  return FoodRepository(ref.watch(appDatabaseProvider));
});

final dailyDiaryEntriesProvider =
    StreamProvider.family<List<FoodDiaryEntry>, String>((ref, dateKey) {
  return ref.watch(foodRepositoryProvider).watchEntriesForDate(dateKey);
});

/// Single source of truth untuk ringkasan "Porsi tercatat", kalori, protein, dan makro harian.
final dailyNutritionSummaryProvider =
    Provider.family<AsyncValue<DailyNutritionSummary>, String>((ref, dateKey) {
  final entriesAsync = ref.watch(dailyDiaryEntriesProvider(dateKey));
  return entriesAsync
      .whenData((entries) => FoodRepository.aggregateEntries(dateKey, entries));
});
