import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import 'file_saver.dart';

class BackupService {
  final AppDatabase _db;
  final FlutterSecureStorage _secureStorage;
  static const _pinHashKey = 'app_pin_sha256';

  BackupService(this._db, [FlutterSecureStorage? storage])
      : _secureStorage = storage ?? const FlutterSecureStorage();

  // --- APP PIN LOCK ---
  Future<void> setPin(String pin) async {
    final hash = sha256.convert(utf8.encode(pin)).toString();
    await _secureStorage.write(key: _pinHashKey, value: hash);
  }

  Future<bool> hasPin() async {
    final v = await _secureStorage.read(key: _pinHashKey);
    return v != null && v.isNotEmpty;
  }

  Future<bool> verifyPin(String pin) async {
    final v = await _secureStorage.read(key: _pinHashKey);
    if (v == null) return true;
    final hash = sha256.convert(utf8.encode(pin)).toString();
    return v == hash;
  }

  Future<void> clearPin() => _secureStorage.delete(key: _pinHashKey);

  // --- EXPORT CSV ---
  Future<String> exportFoodDiaryCsv() async {
    final entries = await _db.select(_db.foodDiaryEntries).get();
    final rows = <List<dynamic>>[
      [
        'date_key',
        'meal_slot',
        'food_name',
        'grams',
        'kcal',
        'protein_g',
        'carbs_g',
        'fat_g',
        'fiber_g',
        'data_source'
      ],
      ...entries.map((e) => [
            e.dateKey,
            e.mealSlot,
            e.foodNameSnapshot,
            e.grams,
            e.kcal ?? '',
            e.proteinGX10 != null ? (e.proteinGX10! / 10.0) : '',
            e.carbsGX10 != null ? (e.carbsGX10! / 10.0) : '',
            e.fatGX10 != null ? (e.fatGX10! / 10.0) : '',
            e.fiberGX10 != null ? (e.fiberGX10! / 10.0) : '',
            e.dataSource,
          ]),
    ];
    return const ListToCsvConverter().convert(rows);
  }

  Future<String> saveCsvToDocuments(String filename, String content) {
    return saveDocumentFile(filename, content);
  }

  // --- BACKUP & RESTORE JSON TERVALIDASI ---
  Future<String> createBackupJson() async {
    final profiles = await _db.select(_db.userProfiles).get();
    final diary = await _db.select(_db.foodDiaryEntries).get();
    final hydration = await _db.select(_db.hydrationLogs).get();
    final body = await _db.select(_db.bodyMeasurements).get();

    final payload = {
      'app': 'chad_routine',
      'schemaVersion': _db.schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'profiles': profiles.map((p) => p.toJson()).toList(),
      'diary': diary.map((d) => d.toJson()).toList(),
      'hydration': hydration.map((h) => h.toJson()).toList(),
      'body': body.map((b) => b.toJson()).toList(),
    };
    final payloadJson = jsonEncode(payload);
    final checksum = sha256.convert(utf8.encode(payloadJson)).toString();

    return jsonEncode({
      'checksum': checksum,
      'payload': payload,
    });
  }

  /// Validasi file, skema, dan checksum SEBELUM menimpa data.
  /// Jika gagal, data lama tidak tersentuh.
  Future<void> restoreFromBackupJson(String rawJson) async {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Format backup tidak valid.');
    }
    final checksum = decoded['checksum']?.toString();
    final payload = decoded['payload'];
    if (checksum == null || payload is! Map<String, dynamic>) {
      throw const FormatException('Struktur backup rusak atau tidak lengkap.');
    }
    if (payload['app'] != 'chad_routine') {
      throw const FormatException(
          'File bukan backup aplikasi Personal Health & Muscle Coach.');
    }
    final schemaVer = payload['schemaVersion'];
    if (schemaVer is! int || schemaVer > _db.schemaVersion) {
      throw FormatException(
          'Versi skema backup ($schemaVer) tidak kompatibel.');
    }

    final expectedChecksum =
        sha256.convert(utf8.encode(jsonEncode(payload))).toString();
    if (checksum != expectedChecksum) {
      throw const FormatException(
          'Checksum backup tidak cocok (file mungkin korup/diubah).');
    }

    // Validasi lolos -> lakukan restore atomik dalam transaksi
    await _db.transaction(() async {
      await _db.delete(_db.foodDiaryEntries).go();
      await _db.delete(_db.hydrationLogs).go();
      await _db.delete(_db.bodyMeasurements).go();

      for (final d in (payload['diary'] as List? ?? [])) {
        final m = d as Map<String, dynamic>;
        await _db.into(_db.foodDiaryEntries).insert(
              FoodDiaryEntriesCompanion.insert(
                dateKey: m['dateKey'],
                mealSlot: m['mealSlot'],
                foodNameSnapshot: m['foodNameSnapshot'],
                grams: m['grams'],
                kcal: Value(m['kcal']),
                proteinGX10: Value(m['proteinGX10']),
                carbsGX10: Value(m['carbsGX10']),
                fatGX10: Value(m['fatGX10']),
                fiberGX10: Value(m['fiberGX10']),
                hasUnknownNutrients: Value(m['hasUnknownNutrients'] ?? false),
                dataSource: m['dataSource'] ?? 'user_entered',
              ),
            );
      }

      for (final h in (payload['hydration'] as List? ?? [])) {
        final m = h as Map<String, dynamic>;
        await _db.into(_db.hydrationLogs).insert(
              HydrationLogsCompanion.insert(
                dateKey: m['dateKey'],
                amountMl: m['amountMl'],
              ),
            );
      }
    });
  }

  Future<void> deleteAllUserData() async {
    await _db.transaction(() async {
      await _db.delete(_db.foodDiaryEntries).go();
      await _db.delete(_db.mealPlanEntries).go();
      await _db.delete(_db.workoutSets).go();
      await _db.delete(_db.workoutSessions).go();
      await _db.delete(_db.dailyRoutines).go();
      await _db.delete(_db.hydrationLogs).go();
      await _db.delete(_db.sleepLogs).go();
      await _db.delete(_db.bodyMeasurements).go();
      await _db.delete(_db.recommendationLogs).go();
      await _db.delete(_db.nutritionTargets).go();
      await _db.delete(_db.userProfiles).go();
    });
  }
}

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(appDatabaseProvider));
});
