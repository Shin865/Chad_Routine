import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/core/database/database_provider.dart';
import 'package:chad_routine/features/wellness/data/wellness_repository.dart';
import 'package:chad_routine/features/wellness/presentation/progress_screen.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  testWidgets(
      'ProgressScreen: database kosong tidak error dan tampilkan empty state',
      (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: ProgressScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan minum'), findsOneWidget);

    await tester.tap(find.text('Progres Tubuh'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada data, catat ukuran pertama'), findsOneWidget);

    await db.close();
  });

  testWidgets(
      'ProgressScreen: 1 data tubuh tampil nilai tunggal tanpa kesimpulan tren',
      (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = WellnessRepository(db);
    await repo.addBodyMeasurement(dateKey: '2026-12-21', weightKg: 65.0);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: ProgressScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progres Tubuh'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Pengukuran tunggal: 65.0 kg'), findsOneWidget);

    await db.close();
  });

  testWidgets(
      'ProgressScreen: banyak data + data parsial (null) + nilai sama tidak error di grafik',
      (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = WellnessRepository(db);
    await repo.addBodyMeasurement(
        dateKey: '2026-12-19', weightKg: 65.0, waistCm: 78.0);
    await repo.addBodyMeasurement(
        dateKey: '2026-12-20', weightKg: 65.0); // parsial null & nilai sama
    await repo.addBodyMeasurement(
        dateKey: '2026-12-21', armCm: 32.5); // tanpa berat/tinggi

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: ProgressScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progres Tubuh'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Rata-rata bergerak (3 terakhir): 65.0 kg'),
        findsOneWidget);
    expect(find.textContaining('BMI Skrining Terbaru'),
        findsNothing); // tanpa tinggi, BMI tidak ditebak

    await db.close();
  });

  test('Agregasi tren & BMI aman terhadap null, 1 data, dan nilai nol', () {
    expect(WellnessRepository.computeSafeBmi(null, 170), isNull);
    expect(WellnessRepository.computeSafeBmi(65, 0), isNull);
    expect(WellnessRepository.computeSafeBmi(65, 170), 22.5);
  });
}
