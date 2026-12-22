import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/utils/formatters.dart';
import 'food_repository.dart';

class MealPlanItemView {
  final MealPlanEntry entry;
  final FoodItem food;
  const MealPlanItemView({required this.entry, required this.food});

  int? get kcal => FoodRepository.scaleNutrient(food.kcalPer100g, entry.grams);
  int? get proteinG {
    final x10 =
        FoodRepository.scaleNutrient(food.proteinGX10Per100g, entry.grams);
    return x10 == null ? null : (x10 / 10.0).round();
  }
}

class MealSwapCandidate {
  final FoodItem food;
  final int grams;
  final int kcal;
  final int proteinG;
  final int? estimatedCostIdr;
  final int deltaKcalVsOriginal;
  final int deltaProteinVsOriginal;
  final String baselineLabel;

  const MealSwapCandidate({
    required this.food,
    required this.grams,
    required this.kcal,
    required this.proteinG,
    this.estimatedCostIdr,
    required this.deltaKcalVsOriginal,
    required this.deltaProteinVsOriginal,
    required this.baselineLabel,
  });
}

class MealPlannerRepository {
  final AppDatabase _db;
  MealPlannerRepository(this._db);

  Stream<List<MealPlanItemView>> watchPlanForDate(String dateKey) {
    final query = (_db.select(_db.mealPlanEntries)
          ..where((t) => t.dateKey.equals(dateKey)))
        .join([
      innerJoin(_db.foodItems,
          _db.foodItems.id.equalsExp(_db.mealPlanEntries.foodId)),
    ]);

    return query.watch().map((rows) {
      return rows
          .map((r) => MealPlanItemView(
                entry: r.readTable(_db.mealPlanEntries),
                food: r.readTable(_db.foodItems),
              ))
          .toList();
    });
  }

  Future<void> generatePlan({
    required DateTime startDate,
    required int days,
    List<String> allergies = const [],
  }) async {
    final foods = await _db.select(_db.foodItems).get();
    final allergySet = allergies.map((e) => e.toLowerCase()).toSet();
    final safeFoods = foods.where((f) {
      final tags = (jsonDecode(f.allergenTagsJson) as List)
          .map((e) => e.toString().toLowerCase())
          .toSet();
      return tags.intersection(allergySet).isEmpty;
    }).toList();

    if (safeFoods.isEmpty) return;

    final proteins = safeFoods
        .where((f) =>
            f.category == 'protein_hewani' || f.category == 'protein_nabati')
        .toList();
    final carbs = safeFoods.where((f) => f.category == 'pokok').toList();
    final veggies = safeFoods
        .where((f) => f.category == 'sayur' || f.category == 'buah')
        .toList();

    for (int d = 0; d < days; d++) {
      final dateKey = IdFormatters.dateKey(startDate.add(Duration(days: d)));
      await (_db.delete(_db.mealPlanEntries)
            ..where((t) => t.dateKey.equals(dateKey)))
          .go();

      final slots = <(String slot, FoodItem? item, int grams)>[
        (
          'sarapan',
          proteins.isNotEmpty ? proteins[d % proteins.length] : safeFoods.first,
          100
        ),
        (
          'makan_siang',
          carbs.isNotEmpty ? carbs[d % carbs.length] : safeFoods.first,
          150
        ),
        (
          'snack_sore',
          veggies.isNotEmpty ? veggies[d % veggies.length] : safeFoods.first,
          110
        ),
        (
          'makan_malam',
          proteins.isNotEmpty
              ? proteins[(d + 1) % proteins.length]
              : safeFoods.first,
          120
        ),
      ];

      for (final (slot, food, grams) in slots) {
        if (food == null) continue;
        final cost = food.estimatedPriceIdrPer100g != null
            ? (food.estimatedPriceIdrPer100g! * grams / 100.0).round()
            : null;
        final pKcal = FoodRepository.scaleNutrient(food.kcalPer100g, grams);
        final pProtX10 =
            FoodRepository.scaleNutrient(food.proteinGX10Per100g, grams);
        await _db.into(_db.mealPlanEntries).insert(
              MealPlanEntriesCompanion.insert(
                dateKey: dateKey,
                mealSlot: slot,
                foodId: food.id,
                grams: grams,
                estimatedCostIdr: Value(cost),
                plannedKcal: Value(pKcal),
                plannedProteinG:
                    Value(pProtX10 != null ? (pProtX10 / 10.0).round() : null),
              ),
            );
      }
    }
  }

  /// Alternatif pengganti menu dari database nyata (termasuk Makanan Saya),
  /// patuh filter alergi, anggaran, waktu persiapan, dan mode kerja praktis.
  Future<List<MealSwapCandidate>> suggestMenuAlternatives({
    required MealPlanItemView original,
    List<String> allergies = const [],
    int? maxBudgetIdr,
    int? maxPrepMinutes,
    bool noCookOnly = false,
  }) async {
    final all = await _db.select(_db.foodItems).get();
    final allergySet = allergies.map((e) => e.toLowerCase().trim()).toSet();

    final origKcal = original.kcal ?? original.entry.plannedKcal ?? 200;
    final origProt = original.proteinG ?? original.entry.plannedProteinG ?? 15;
    final baseline =
        '${original.food.name} ($origKcal kkal, $origProt g protein)';

    final candidates = <MealSwapCandidate>[];
    for (final f in all) {
      if (f.id == original.food.id) continue;
      if (f.kcalPer100g == null || f.proteinGX10Per100g == null) continue;
      final tags = (jsonDecode(f.allergenTagsJson) as List)
          .map((e) => e.toString().toLowerCase())
          .toSet();
      if (tags.intersection(allergySet).isNotEmpty) continue;
      if (noCookOnly && !f.noCook) continue;
      if (maxPrepMinutes != null && f.prepTimeMinutes > maxPrepMinutes) {
        continue;
      }

      final grams = original.entry.grams;
      final cost = f.estimatedPriceIdrPer100g != null
          ? (f.estimatedPriceIdrPer100g! * grams / 100.0).round()
          : null;
      if (maxBudgetIdr != null && cost != null && cost > maxBudgetIdr) {
        continue;
      }

      final kcal = FoodRepository.scaleNutrient(f.kcalPer100g, grams) ?? 0;
      final prot =
          ((FoodRepository.scaleNutrient(f.proteinGX10Per100g, grams) ?? 0) /
                  10.0)
              .round();

      candidates.add(
        MealSwapCandidate(
          food: f,
          grams: grams,
          kcal: kcal,
          proteinG: prot,
          estimatedCostIdr: cost,
          deltaKcalVsOriginal: kcal - origKcal,
          deltaProteinVsOriginal: prot - origProt,
          baselineLabel: baseline,
        ),
      );
    }

    candidates.sort((a, b) {
      final scoreA =
          (a.deltaProteinVsOriginal.abs() * 5) + a.deltaKcalVsOriginal.abs();
      final scoreB =
          (b.deltaProteinVsOriginal.abs() * 5) + b.deltaKcalVsOriginal.abs();
      return scoreA.compareTo(scoreB);
    });
    return candidates;
  }

  Future<void> swapMealPlanFood(
    MealPlanEntry entry,
    FoodItem newFood,
    int grams, {
    String? originalFoodName,
  }) async {
    final cost = newFood.estimatedPriceIdrPer100g != null
        ? (newFood.estimatedPriceIdrPer100g! * grams / 100.0).round()
        : null;
    await (_db.update(_db.mealPlanEntries)..where((t) => t.id.equals(entry.id)))
        .write(MealPlanEntriesCompanion(
      foodId: Value(newFood.id),
      grams: Value(grams),
      estimatedCostIdr: Value(cost),
      replacedFromFoodName:
          Value(entry.replacedFromFoodName ?? originalFoodName),
    ));
  }

  /// Tandai selesai dari rencana makan -> buat entri Food Diary (actual) dengan konfirmasi porsi,
  /// tanpa hitung ganda jika sudah pernah ditandai selesai.
  Future<void> confirmAndLogMealPlanItem({
    required MealPlanItemView item,
    required int confirmedGrams,
    required FoodRepository foodRepo,
  }) async {
    if (!item.entry.isCompleted) {
      await foodRepo.logFoodEntry(
        dateKey: item.entry.dateKey,
        mealSlot: item.entry.mealSlot,
        food: item.food,
        grams: confirmedGrams,
        overrideDataSource: 'actual',
        notes: 'Dikonfirmasi dari rencana menu',
      );
      await (_db.update(_db.mealPlanEntries)
            ..where((t) => t.id.equals(item.entry.id)))
          .write(MealPlanEntriesCompanion(
        grams: Value(confirmedGrams),
        isCompleted: const Value(true),
      ));
    }
  }

  Future<void> toggleCompleted(MealPlanEntry entry, bool completed) async {
    await (_db.update(_db.mealPlanEntries)..where((t) => t.id.equals(entry.id)))
        .write(MealPlanEntriesCompanion(isCompleted: Value(completed)));
  }
}

final mealPlannerRepositoryProvider = Provider<MealPlannerRepository>((ref) {
  return MealPlannerRepository(ref.watch(appDatabaseProvider));
});

final dailyMealPlanProvider =
    StreamProvider.family<List<MealPlanItemView>, String>((ref, dateKey) {
  return ref.watch(mealPlannerRepositoryProvider).watchPlanForDate(dateKey);
});
