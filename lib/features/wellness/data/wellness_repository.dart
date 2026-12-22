import 'dart:io';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

class MicronutrientReference {
  final String name;
  final String unit;
  final int maleTarget;
  final int femaleTarget;
  final String source;

  const MicronutrientReference({
    required this.name,
    required this.unit,
    required this.maleTarget,
    required this.femaleTarget,
    required this.source,
  });
}

class StrengthProgressSummary {
  final String exerciseName;
  final int bestWeightKgX10;
  final int bestReps;
  final int completedSetsCount;

  const StrengthProgressSummary({
    required this.exerciseName,
    required this.bestWeightKgX10,
    required this.bestReps,
    required this.completedSetsCount,
  });
}

class WellnessRepository {
  final AppDatabase _db;
  WellnessRepository(this._db);

  static const List<MicronutrientReference> micronutrientRefs = [
    MicronutrientReference(
      name: 'Vitamin C',
      unit: 'mg',
      maleTarget: 90,
      femaleTarget: 75,
      source: 'AKG Kemenkes RI / IOM (Dewasa)',
    ),
    MicronutrientReference(
      name: 'Kalsium',
      unit: 'mg',
      maleTarget: 1000,
      femaleTarget: 1000,
      source: 'AKG Kemenkes RI (Dewasa 19–49 thn)',
    ),
    MicronutrientReference(
      name: 'Zat Besi',
      unit: 'mg',
      maleTarget: 9,
      femaleTarget: 18,
      source: 'AKG Kemenkes RI (Dewasa)',
    ),
    MicronutrientReference(
      name: 'Natrium (Batas Anjuran)',
      unit: 'mg',
      maleTarget: 2000,
      femaleTarget: 2000,
      source: 'WHO / Permenkes (maks <2000 mg/hari)',
    ),
  ];

  // --- HIDRASI ---
  Future<void> addHydration(String dateKey, int amountMl) async {
    await _db.into(_db.hydrationLogs).insert(
          HydrationLogsCompanion.insert(dateKey: dateKey, amountMl: amountMl),
        );
  }

  Stream<List<HydrationLog>> watchHydrationForDate(String dateKey) {
    return (_db.select(_db.hydrationLogs)
          ..where((t) => t.dateKey.equals(dateKey))
          ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)]))
        .watch();
  }

  // --- TIDUR ---
  static int computeSleepDurationMinutes(DateTime bedTime, DateTime wakeTime) {
    var diff = wakeTime.difference(bedTime).inMinutes;
    if (diff < 0) {
      diff += 24 * 60;
    }
    return diff;
  }

  Future<void> addSleepLog({
    required String dateKey,
    required DateTime bedTime,
    required DateTime wakeTime,
    required int qualityScore,
    String notes = '',
  }) async {
    final duration = computeSleepDurationMinutes(bedTime, wakeTime);
    await _db.into(_db.sleepLogs).insert(
          SleepLogsCompanion.insert(
            dateKey: dateKey,
            bedTime: bedTime,
            wakeTime: wakeTime,
            durationMinutes: duration,
            qualityScore: qualityScore,
            notes: Value(notes),
          ),
        );
  }

  Stream<List<SleepLog>> watchRecentSleepLogs() {
    return (_db.select(_db.sleepLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.wakeTime)])
          ..limit(14))
        .watch();
  }

  // --- PROGRES TUBUH ---
  Future<int> addBodyMeasurement({
    required String dateKey,
    double? weightKg,
    double? heightCm,
    double? waistCm,
    double? chestCm,
    double? armCm,
    double? thighCm,
    String? photoPath,
  }) async {
    return _db.into(_db.bodyMeasurements).insert(
          BodyMeasurementsCompanion.insert(
            dateKey: dateKey,
            weightKgX10:
                Value(weightKg != null ? (weightKg * 10).round() : null),
            heightCmX10:
                Value(heightCm != null ? (heightCm * 10).round() : null),
            waistCmX10: Value(waistCm != null ? (waistCm * 10).round() : null),
            chestCmX10: Value(chestCm != null ? (chestCm * 10).round() : null),
            armCmX10: Value(armCm != null ? (armCm * 10).round() : null),
            thighCmX10: Value(thighCm != null ? (thighCm * 10).round() : null),
            photoPath: Value(photoPath),
          ),
        );
  }

  Future<void> updateBodyMeasurement({
    required int id,
    required String dateKey,
    double? weightKg,
    double? heightCm,
    double? waistCm,
    double? chestCm,
    double? armCm,
    double? thighCm,
    String? photoPath,
  }) async {
    await (_db.update(_db.bodyMeasurements)..where((t) => t.id.equals(id)))
        .write(
      BodyMeasurementsCompanion(
        dateKey: Value(dateKey),
        weightKgX10: Value(weightKg != null ? (weightKg * 10).round() : null),
        heightCmX10: Value(heightCm != null ? (heightCm * 10).round() : null),
        waistCmX10: Value(waistCm != null ? (waistCm * 10).round() : null),
        chestCmX10: Value(chestCm != null ? (chestCm * 10).round() : null),
        armCmX10: Value(armCm != null ? (armCm * 10).round() : null),
        thighCmX10: Value(thighCm != null ? (thighCm * 10).round() : null),
        photoPath: Value(photoPath),
      ),
    );
  }

  Future<void> deleteBodyMeasurement(BodyMeasurement item) async {
    if (!kIsWeb && item.photoPath != null && item.photoPath!.isNotEmpty) {
      final f = File(item.photoPath!);
      if (await f.exists()) {
        await f.delete();
      }
    }
    await (_db.delete(_db.bodyMeasurements)..where((t) => t.id.equals(item.id)))
        .go();
  }

  Stream<List<BodyMeasurement>> watchBodyMeasurements() {
    return (_db.select(_db.bodyMeasurements)
          ..orderBy([
            (t) => OrderingTerm.asc(t.dateKey),
            (t) => OrderingTerm.asc(t.recordedAt)
          ]))
        .watch();
  }

  /// Hitung rata-rata bergerak (moving average) 3 pengukuran terakhir untuk berat badan.
  /// Mengembalikan null jika < 2 titik data agar tidak menyimpulkan tren dari 1 pengukuran.
  static double? computeMovingAverageWeightKg(List<BodyMeasurement> items) {
    final weights = items
        .where((e) => e.weightKgX10 != null && e.weightKgX10! > 0)
        .map((e) => e.weightKgX10! / 10.0)
        .toList();
    if (weights.length < 2) return null;
    final slice =
        weights.length <= 3 ? weights : weights.sublist(weights.length - 3);
    final avg = slice.reduce((a, b) => a + b) / slice.length;
    if (avg.isNaN || avg.isInfinite) return null;
    return avg;
  }

  /// Hitung BMI hanya jika berat dan tinggi sama-sama > 0.
  static double? computeSafeBmi(double? weightKg, double? heightCm) {
    if (weightKg == null ||
        heightCm == null ||
        weightKg <= 0 ||
        heightCm <= 0) {
      return null;
    }
    final hM = heightCm / 100.0;
    final bmi = weightKg / (hM * hM);
    if (bmi.isNaN || bmi.isInfinite) return null;
    return double.parse(bmi.toStringAsFixed(1));
  }

  // --- KEKUATAN LATIHAN ---
  Stream<List<StrengthProgressSummary>> watchStrengthProgress() {
    final query = (_db.select(_db.workoutSets)
          ..where((t) => t.isCompleted.equals(true)))
        .join([
      innerJoin(_db.exercises,
          _db.exercises.id.equalsExp(_db.workoutSets.exerciseId)),
    ]);

    return query.watch().map((rows) {
      final Map<String, List<WorkoutSet>> byEx = {};
      for (final r in rows) {
        final set = r.readTable(_db.workoutSets);
        final ex = r.readTable(_db.exercises);
        byEx.putIfAbsent(ex.name, () => []).add(set);
      }

      return byEx.entries.map((entry) {
        int maxW = 0;
        int maxR = 0;
        for (final s in entry.value) {
          if (s.weightKgX10 > maxW) maxW = s.weightKgX10;
          final r = s.actualReps ?? s.targetReps;
          if (r > maxR) maxR = r;
        }
        return StrengthProgressSummary(
          exerciseName: entry.key,
          bestWeightKgX10: maxW,
          bestReps: maxR,
          completedSetsCount: entry.value.length,
        );
      }).toList()
        ..sort((a, b) => b.completedSetsCount.compareTo(a.completedSetsCount));
    });
  }
}

final wellnessRepositoryProvider = Provider<WellnessRepository>((ref) {
  return WellnessRepository(ref.watch(appDatabaseProvider));
});

final dailyHydrationProvider =
    StreamProvider.family<List<HydrationLog>, String>((ref, dateKey) {
  return ref.watch(wellnessRepositoryProvider).watchHydrationForDate(dateKey);
});

final recentSleepLogsProvider = StreamProvider<List<SleepLog>>((ref) {
  return ref.watch(wellnessRepositoryProvider).watchRecentSleepLogs();
});

final bodyMeasurementsProvider = StreamProvider<List<BodyMeasurement>>((ref) {
  return ref.watch(wellnessRepositoryProvider).watchBodyMeasurements();
});

final strengthProgressProvider =
    StreamProvider<List<StrengthProgressSummary>>((ref) {
  return ref.watch(wellnessRepositoryProvider).watchStrengthProgress();
});
