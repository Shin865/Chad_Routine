import 'dart:convert';
import 'dart:math' as math;
import '../../../core/database/app_database.dart';
import '../data/food_repository.dart';

class NutritionGap {
  final int? remainingKcal; // negatif = kelebihan (deviasi netral)
  final int? remainingProteinG;
  final int? remainingCarbsG;
  final int? remainingFatG;
  final int? remainingFiberG;
  final bool isPortionOnlyMode;
  final bool hasAnyLogToday;

  const NutritionGap({
    this.remainingKcal,
    this.remainingProteinG,
    this.remainingCarbsG,
    this.remainingFatG,
    this.remainingFiberG,
    required this.isPortionOnlyMode,
    required this.hasAnyLogToday,
  });
}

class FoodRecommendationItem {
  final FoodItem food;
  final int recommendedGrams;
  final int? estimatedKcal;
  final int? estimatedProteinG;
  final int? estimatedCarbsG;
  final int? estimatedFatG;
  final int? estimatedCostIdr;
  final String dataSource;
  final String scoreReason;
  final double matchScore;

  const FoodRecommendationItem({
    required this.food,
    required this.recommendedGrams,
    this.estimatedKcal,
    this.estimatedProteinG,
    this.estimatedCarbsG,
    this.estimatedFatG,
    this.estimatedCostIdr,
    required this.dataSource,
    required this.scoreReason,
    required this.matchScore,
  });
}

class FoodRecommendationResult {
  final NutritionGap gap;
  final List<FoodRecommendationItem> alternatives;
  final String? compromiseNote;
  final String? statusMessage;

  const FoodRecommendationResult({
    required this.gap,
    required this.alternatives,
    this.compromiseNote,
    this.statusMessage,
  });
}

class FoodRecommendationService {
  static NutritionGap computeGap({
    required NutritionTarget? target,
    required DailyNutritionSummary summary,
    required bool calorieHiddenMode,
  }) {
    if (target == null || target.isPortionOnlyMode || calorieHiddenMode) {
      return NutritionGap(
        isPortionOnlyMode: true,
        hasAnyLogToday: summary.hasAnyLog,
      );
    }

    return NutritionGap(
      remainingKcal: target.targetKcal != null
          ? target.targetKcal! - summary.totalKcal
          : null,
      remainingProteinG:
          target.proteinG != null ? target.proteinG! - summary.proteinG : null,
      remainingCarbsG:
          target.carbsG != null ? target.carbsG! - summary.carbsG : null,
      remainingFatG: target.fatG != null ? target.fatG! - summary.fatG : null,
      remainingFiberG:
          target.fiberG != null ? target.fiberG! - summary.fiberG : null,
      isPortionOnlyMode: false,
      hasAnyLogToday: summary.hasAnyLog,
    );
  }

  FoodRecommendationResult recommend({
    required List<FoodItem> allFoods,
    required Map<int, int> defaultServingGramsByFoodId,
    required NutritionTarget? target,
    required DailyNutritionSummary summary,
    required bool calorieHiddenMode,
    List<String> allergies = const [],
    int? maxBudgetIdr,
    int? maxPrepMinutes,
    bool noCookOnly = false,
  }) {
    final gap = computeGap(
      target: target,
      summary: summary,
      calorieHiddenMode: calorieHiddenMode,
    );

    final allergySet = allergies.map((e) => e.toLowerCase().trim()).toSet();

    // Hard filter alergi, anggaran, waktu, tanpa masak
    final candidates = allFoods.where((food) {
      if (food.kcalPer100g == null || food.proteinGX10Per100g == null) {
        return false;
      }
      final tags = (jsonDecode(food.allergenTagsJson) as List)
          .map((e) => e.toString().toLowerCase())
          .toSet();
      if (tags.intersection(allergySet).isNotEmpty) return false;
      if (noCookOnly && !food.noCook) return false;
      if (maxPrepMinutes != null && food.prepTimeMinutes > maxPrepMinutes) {
        return false;
      }
      final grams = defaultServingGramsByFoodId[food.id] ?? 100;
      if (maxBudgetIdr != null && food.estimatedPriceIdrPer100g != null) {
        final cost = (food.estimatedPriceIdrPer100g! * grams / 100.0).round();
        if (cost > maxBudgetIdr) return false;
      }
      return true;
    }).toList();

    if (candidates.isEmpty) {
      return FoodRecommendationResult(
        gap: gap,
        alternatives: const [],
        statusMessage:
            'Tidak ada kandidat pangan yang cocok dengan filter alergi, anggaran, atau waktu persiapan saat ini. Longgarkan filter atau tambahkan bahan pangan baru.',
      );
    }

    String? statusMsg;
    if (!gap.hasAnyLogToday) {
      statusMsg =
          'Anda belum mencatat makanan hari ini (belum ada log bukan berarti 0 konsumsi). Berikut rekomendasi awal yang bisa dipilih.';
    }

    if (gap.isPortionOnlyMode) {
      // Mode tanpa angka kalori: pilih sumber protein + seimbang
      final ranked = candidates.map((food) {
        final grams = defaultServingGramsByFoodId[food.id] ?? 100;
        final protG = ((food.proteinGX10Per100g! * grams) / 1000.0).round();
        final cost = food.estimatedPriceIdrPer100g != null
            ? (food.estimatedPriceIdrPer100g! * grams / 100.0).round()
            : null;
        final score = protG.toDouble() + (food.noCook ? 3.0 : 0.0);
        return FoodRecommendationItem(
          food: food,
          recommendedGrams: grams,
          estimatedKcal: null, // Disembunyikan pada mode porsi
          estimatedProteinG: protG,
          estimatedCostIdr: cost,
          dataSource: food.dataSource,
          scoreReason:
              'Panduan porsi seimbang: sumber protein & praktis (${food.prepTimeMinutes} mnt).',
          matchScore: score,
        );
      }).toList()
        ..sort((a, b) => b.matchScore.compareTo(a.matchScore));

      return FoodRecommendationResult(
        gap: gap,
        alternatives:
            ranked.take(math.max(3, math.min(5, ranked.length))).toList(),
        statusMessage: statusMsg ??
            'Mode tanpa angka kalori aktif: pilih 1 porsi protein + karbohidrat kompleks + sayur.',
      );
    }

    final remKcal = gap.remainingKcal ?? 500;
    final remProt = gap.remainingProteinG ?? 25;

    String? compromiseNote;
    if (remKcal < 200 && remProt >= 20) {
      compromiseNote =
          'Kalori tersisa kecil ($remKcal kkal) sementara kebutuhan protein masih cukup besar ($remProt g). '
          'Kompromi sehat: prioritaskan protein padat rendah lemak (mis. putih telur atau dada ayam rebus), atau izinkan sedikit penyesuaian kalori tanpa memaksa.';
    }

    final scored = candidates.map((food) {
      final grams = defaultServingGramsByFoodId[food.id] ?? 100;
      final kcal = FoodRepository.scaleNutrient(food.kcalPer100g, grams) ?? 0;
      final prot = ((food.proteinGX10Per100g! * grams) / 1000.0).round();
      final carb = food.carbsGX10Per100g != null
          ? ((food.carbsGX10Per100g! * grams) / 1000.0).round()
          : null;
      final fat = food.fatGX10Per100g != null
          ? ((food.fatGX10Per100g! * grams) / 1000.0).round()
          : null;
      final cost = food.estimatedPriceIdrPer100g != null
          ? (food.estimatedPriceIdrPer100g! * grams / 100.0).round()
          : null;

      // Skor deterministik: kedekatan terhadap sisa protein & sisa kalori tanpa melampaui batas kalori terlalu jauh
      double score = 0;
      if (remProt > 0) {
        score += math.min(prot, remProt) * 3.0;
      }
      if (remKcal > 0) {
        final kcalDiff = (remKcal - kcal).abs();
        score += math.max(0, 40.0 - kcalDiff / 15.0);
        if (kcal > remKcal + 100) {
          score -= (kcal - remKcal) / 10.0;
        }
      } else {
        // Jika target kalori sudah tercapai/terlampaui, utamakan opsi rendah kalori tinggi protein
        score += prot * 2.0 - kcal / 20.0;
      }
      if (food.noCook) score += 4.0;

      final reasonParts = <String>[
        'Menyumbang ~$prot g protein',
        '$kcal kkal',
        if (cost != null) 'estimasi Rp $cost',
        if (food.noCook) 'praktis tanpa masak',
      ];

      return FoodRecommendationItem(
        food: food,
        recommendedGrams: grams,
        estimatedKcal: kcal,
        estimatedProteinG: prot,
        estimatedCarbsG: carb,
        estimatedFatG: fat,
        estimatedCostIdr: cost,
        dataSource: food.dataSource,
        scoreReason: reasonParts.join(' • '),
        matchScore: score,
      );
    }).toList()
      ..sort((a, b) => b.matchScore.compareTo(a.matchScore));

    return FoodRecommendationResult(
      gap: gap,
      alternatives: scored.take(math.min(5, scored.length)).toList(),
      compromiseNote: compromiseNote,
      statusMessage: statusMsg,
    );
  }
}
