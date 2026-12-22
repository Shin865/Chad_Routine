import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';

class _SeedFood {
  final String name;
  final String altNames;
  final String category;
  final String state;
  final int? kcal;
  final int? proteinX10;
  final int? carbsX10;
  final int? fatX10;
  final int? fiberX10;
  final int? sodiumMg;
  final String dataSource = 'estimated';
  final String sourceDetail =
      'Estimasi standar porsi Indonesia (dapat diperbarui via impor CSV TKPI)';
  final int priceIdrPer100g;
  final int prepMinutes;
  final bool noCook;
  final List<String> allergens;
  final List<(String label, int grams, int? minG, int? maxG, bool est)>
      portions;

  const _SeedFood({
    required this.name,
    this.altNames = '',
    required this.category,
    this.state = 'cooked',
    required this.kcal,
    required this.proteinX10,
    required this.carbsX10,
    required this.fatX10,
    this.fiberX10,
    this.sodiumMg,
    required this.priceIdrPer100g,
    this.prepMinutes = 10,
    this.noCook = false,
    this.allergens = const [],
    required this.portions,
  });
}

class FoodSeedService {
  final AppDatabase _db;

  FoodSeedService(this._db);

  static const List<_SeedFood> _initialFoods = [
    _SeedFood(
      name: 'Nasi Putih Matang',
      altNames: 'nasi, beras putih masak',
      category: 'pokok',
      kcal: 130,
      proteinX10: 27,
      carbsX10: 282,
      fatX10: 3,
      fiberX10: 4,
      sodiumMg: 1,
      priceIdrPer100g: 2000,
      prepMinutes: 5,
      noCook: true,
      portions: [
        ('centong', 100, null, null, true),
        ('mangkuk', 200, null, null, true),
      ],
    ),
    _SeedFood(
      name: 'Nasi Merah Matang',
      altNames: 'beras merah',
      category: 'pokok',
      kcal: 111,
      proteinX10: 26,
      carbsX10: 230,
      fatX10: 9,
      fiberX10: 18,
      sodiumMg: 5,
      priceIdrPer100g: 3000,
      prepMinutes: 5,
      noCook: true,
      portions: [('centong', 100, null, null, true)],
    ),
    _SeedFood(
      name: 'Dada Ayam Panggang / Rebus (tanpa kulit)',
      altNames: 'ayam dada, chicken breast',
      category: 'protein_hewani',
      kcal: 165,
      proteinX10: 310,
      carbsX10: 0,
      fatX10: 36,
      fiberX10: 0,
      sodiumMg: 74,
      priceIdrPer100g: 6500,
      prepMinutes: 15,
      portions: [('potong', 100, null, null, true)],
    ),
    _SeedFood(
      name: 'Telur Ayam Rebus',
      altNames: 'telur rebus, telor',
      category: 'protein_hewani',
      kcal: 155,
      proteinX10: 126,
      carbsX10: 11,
      fatX10: 106,
      fiberX10: 0,
      sodiumMg: 124,
      priceIdrPer100g: 3500,
      prepMinutes: 10,
      allergens: ['telur'],
      portions: [('butir / potong', 55, null, null, true)],
    ),
    _SeedFood(
      name: 'Putih Telur Rebus',
      altNames: 'egg white',
      category: 'protein_hewani',
      kcal: 52,
      proteinX10: 109,
      carbsX10: 7,
      fatX10: 2,
      fiberX10: 0,
      sodiumMg: 166,
      priceIdrPer100g: 4000,
      prepMinutes: 10,
      allergens: ['telur'],
      portions: [('butir putih', 33, null, null, true)],
    ),
    _SeedFood(
      name: 'Tempe Goreng / Bacem',
      altNames: 'tempe',
      category: 'protein_nabati',
      kcal: 193,
      proteinX10: 185,
      carbsX10: 94,
      fatX10: 108,
      fiberX10: null, // Contoh nilai tidak diketahui (bukan 0)
      sodiumMg: null,
      priceIdrPer100g: 2500,
      prepMinutes: 5,
      noCook: true,
      allergens: ['kedelai'],
      portions: [('potong sedang', 50, null, null, true)],
    ),
    _SeedFood(
      name: 'Tahu Putih Kukus / Rebus',
      altNames: 'tahu',
      category: 'protein_nabati',
      kcal: 76,
      proteinX10: 81,
      carbsX10: 19,
      fatX10: 48,
      fiberX10: 3,
      sodiumMg: 7,
      priceIdrPer100g: 2000,
      prepMinutes: 5,
      noCook: true,
      allergens: ['kedelai'],
      portions: [('potong besar', 80, null, null, true)],
    ),
    _SeedFood(
      name: 'Ikan Kembung Bakar / Panggang',
      altNames: 'ikan kembung',
      category: 'protein_hewani',
      kcal: 167,
      proteinX10: 214,
      carbsX10: 0,
      fatX10: 85,
      fiberX10: 0,
      sodiumMg: null,
      priceIdrPer100g: 5500,
      prepMinutes: 20,
      allergens: ['seafood'],
      portions: [('ekor / potong', 90, null, null, true)],
    ),
    _SeedFood(
      name: 'Susu UHT Rendah Lemak',
      altNames: 'susu low fat',
      category: 'minuman',
      state: 'ready',
      kcal: 42,
      proteinX10: 34,
      carbsX10: 50,
      fatX10: 10,
      fiberX10: 0,
      sodiumMg: 44,
      priceIdrPer100g: 2200,
      prepMinutes: 1,
      noCook: true,
      allergens: ['susu'],
      portions: [('gelas (250 ml)', 250, null, null, true)],
    ),
    _SeedFood(
      name: 'Pisang Ambon / Cavendish',
      altNames: 'pisang',
      category: 'buah',
      state: 'ready',
      kcal: 89,
      proteinX10: 11,
      carbsX10: 228,
      fatX10: 3,
      fiberX10: 26,
      sodiumMg: 1,
      priceIdrPer100g: 2500,
      prepMinutes: 1,
      noCook: true,
      portions: [('buah sedang', 110, null, null, true)],
    ),
    _SeedFood(
      name: 'Sayur Tumis Kangkung / Bayam',
      altNames: 'tumis sayur, kangkung, bayam',
      category: 'sayur',
      kcal: 45,
      proteinX10: 25,
      carbsX10: 45,
      fatX10: 20,
      fiberX10: 22,
      sodiumMg: null,
      priceIdrPer100g: 2000,
      prepMinutes: 10,
      portions: [('mangkuk / porsi', 120, 90, 150, true)],
    ),
    _SeedFood(
      name: 'Oatmeal Instan (kering)',
      altNames: 'oat, gandum',
      category: 'pokok',
      state: 'raw',
      kcal: 379,
      proteinX10: 132,
      carbsX10: 677,
      fatX10: 65,
      fiberX10: 101,
      sodiumMg: 6,
      priceIdrPer100g: 4500,
      prepMinutes: 3,
      noCook: true,
      allergens: ['gluten'],
      portions: [
        ('sendok makan', 10, null, null, true),
        ('porsi (4 sdm)', 40, null, null, true)
      ],
    ),
    _SeedFood(
      name: 'Paket Warteg (Nasi + Ayam + Sayur) [Estimasi Warung]',
      altNames: 'nasi warteg, makan siang warung',
      category: 'warung',
      state: 'ready',
      kcal: 155,
      proteinX10: 75,
      carbsX10: 200,
      fatX10: 48,
      fiberX10: null,
      sodiumMg: null,
      priceIdrPer100g: 4500,
      prepMinutes: 2,
      noCook: true,
      portions: [('porsi warung', 380, 320, 450, true)],
    ),
    _SeedFood(
      name: 'Kacang Tanah Sangrai',
      altNames: 'kacang',
      category: 'snack',
      state: 'ready',
      kcal: 585,
      proteinX10: 244,
      carbsX10: 215,
      fatX10: 497,
      fiberX10: 80,
      sodiumMg: 6,
      priceIdrPer100g: 4500,
      prepMinutes: 1,
      noCook: true,
      allergens: ['kacang'],
      portions: [('genggam (30g)', 30, null, null, true)],
    ),
  ];

  Future<void> ensureSeeded() async {
    final existing = await (_db.select(_db.foodItems)..limit(1)).get();
    if (existing.isNotEmpty) return;

    for (final item in _initialFoods) {
      final foodId = await _db.into(_db.foodItems).insert(
            FoodItemsCompanion.insert(
              name: item.name,
              altNames: Value(item.altNames),
              category: item.category,
              state: Value(item.state),
              kcalPer100g: Value(item.kcal),
              proteinGX10Per100g: Value(item.proteinX10),
              carbsGX10Per100g: Value(item.carbsX10),
              fatGX10Per100g: Value(item.fatX10),
              fiberGX10Per100g: Value(item.fiberX10),
              sodiumMgPer100g: Value(item.sodiumMg),
              dataSource: item.dataSource,
              sourceDetail: item.sourceDetail,
              completenessScore: Value(item.fiberX10 == null ? 75 : 100),
              estimatedPriceIdrPer100g: Value(item.priceIdrPer100g),
              prepTimeMinutes: Value(item.prepMinutes),
              noCook: Value(item.noCook),
              allergenTagsJson: Value(jsonEncode(item.allergens)),
            ),
          );

      for (final p in item.portions) {
        await _db.into(_db.foodPortions).insert(
              FoodPortionsCompanion.insert(
                foodId: foodId,
                label: p.$1,
                grams: p.$2,
                minGrams: Value(p.$3),
                maxGrams: Value(p.$4),
                isEstimated: Value(p.$5),
              ),
            );
      }
    }
  }

  /// Impor data pangan dari CSV yang disediakan pengguna (mis. ekspor TKPI lokal).
  /// Nilai kosong diperlakukan sebagai NULL (unknown), BUKAN 0.
  Future<int> importFromCsv(String csvContent) async {
    final rows = const CsvToListConverter(eol: '\n').convert(csvContent.trim());
    if (rows.length < 2) return 0;

    int imported = 0;
    for (int i = 1; i < rows.length; i++) {
      final r = rows[i];
      if (r.isEmpty || r[0].toString().trim().isEmpty) continue;

      int? parseInt(dynamic v) {
        final s = v?.toString().trim() ?? '';
        if (s.isEmpty) return null;
        return int.tryParse(s);
      }

      int? parseX10(dynamic v) {
        final s = v?.toString().trim().replaceAll(',', '.') ?? '';
        if (s.isEmpty) return null;
        final d = double.tryParse(s);
        return d == null ? null : (d * 10).round();
      }

      final name = r[0].toString().trim();
      final alt = r.length > 1 ? r[1].toString().trim() : '';
      final category = r.length > 2 && r[2].toString().trim().isNotEmpty
          ? r[2].toString().trim()
          : 'pokok';
      final state = r.length > 3 && r[3].toString().trim().isNotEmpty
          ? r[3].toString().trim()
          : 'cooked';
      final kcal = r.length > 4 ? parseInt(r[4]) : null;
      final protX10 = r.length > 5 ? parseX10(r[5]) : null;
      final carbX10 = r.length > 6 ? parseX10(r[6]) : null;
      final fatX10 = r.length > 7 ? parseX10(r[7]) : null;
      final fiberX10 = r.length > 8 ? parseX10(r[8]) : null;
      final sodium = r.length > 9 ? parseInt(r[9]) : null;
      final servingName = r.length > 10 ? r[10].toString().trim() : 'porsi';
      final servingGrams = r.length > 11 ? (parseInt(r[11]) ?? 100) : 100;
      final sourceLabel = r.length > 12 && r[12].toString().trim().isNotEmpty
          ? r[12].toString().trim()
          : 'Impor CSV Pengguna';

      final foodId = await _db.into(_db.foodItems).insert(
            FoodItemsCompanion.insert(
              name: name,
              altNames: Value(alt),
              category: category,
              state: Value(state),
              kcalPer100g: Value(kcal),
              proteinGX10Per100g: Value(protX10),
              carbsGX10Per100g: Value(carbX10),
              fatGX10Per100g: Value(fatX10),
              fiberGX10Per100g: Value(fiberX10),
              sodiumMgPer100g: Value(sodium),
              dataSource: 'user_entered',
              sourceDetail: sourceLabel,
              completenessScore: Value(fiberX10 == null ? 75 : 100),
            ),
          );

      await _db.into(_db.foodPortions).insert(
            FoodPortionsCompanion.insert(
              foodId: foodId,
              label: servingName.isEmpty ? 'porsi' : servingName,
              grams: servingGrams > 0 ? servingGrams : 100,
              isEstimated: const Value(false),
            ),
          );
      imported++;
    }
    return imported;
  }
}
