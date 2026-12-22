# Laporan Pengujian (Test Report)

Dieksekusi pada lingkungan teraudit (`Flutter 3.24.5`, `Dart 3.5.4`).

| Pengujian | Cakupan | Hasil | Bukti |
| :--- | :--- | :--- | :--- |
| `dart format --output=none --set-exit-if-changed lib test` | Konsistensi format seluruh file Dart | **PASS** (0 changed) | `Formatted 54 files (0 changed)` |
| `flutter analyze` | Analisis statis seluruh codebase | **PASS** (0 issues) | `No issues found!` |
| Grep lint UI pada `lib/` (di luar `app_tokens.dart` & `app_theme.dart`) | Gradien, `BoxShadow`, `Colors.*`, `Color(0x...)`, `withOpacity`, shimmer | **PASS** (0 pelanggaran kode) | Hanya 1 komentar doc di `state_views.dart` |
| `test/routine_and_ui_test.dart` | Rutinitas deskripsi jelas & swap, Skip alasan wajib & aturan deterministik, Ganti menu makan & actual logging, 40 gerakan (10 otot × ≥4 variasi), Migrasi DB v2->v3, Widget test `textScale 1.3` + `disableAnimations` | **PASS** (5/5) | `All tests passed!` |
| `test/repro_progress_test.dart` | Regresi Progress (kosong, 1 data, banyak data + parsial null + nilai sama, BMI aman) | **PASS** (4/4) | `All tests passed!` |
| `test/custom_food_and_photo_test.dart` | Validasi makanan sendiri, Makanan Saya CRUD, snapshot riwayat, kalori saja, estimasi foto | **PASS** (2/2) | `All tests passed!` |
| `test/gym_and_sport_test.dart` | Rekomendasi Gym deterministik, Opsi Olahraga & WHO progress, Migrasi DB v1->v2 | **PASS** (3/3) | `All tests passed!` |
| `test/golden_nutrition_test.dart` | 7 kasus golden dataset BMR/TDEE/makro/safety floor/BMI/mode porsi | **PASS** (7/7) | `All tests passed!` |
| `test/food_and_recommendation_test.dart` | Seed pangan, unknown vs 0, CSV import, CRUD diary, resep, rekomendasi | **PASS** (3/3) | `All tests passed!` |
| `test/workout_and_wellness_test.dart` | 10 kelompok otot, overload aman, auto-save, reschedule, tidur, red-team AI, backup/restore | **PASS** (5/5) | `All tests passed!` |
| `test/widget_test.dart` | UI Onboarding kondisi tubuh netral & berat/tinggi opsional | **PASS** (1/1) | `All tests passed!` |
| `taste-skill/scripts/inspect.mjs` | Pemeriksa browser web | **N/A** (berbasis web) | Tidak dapat dijalankan pada Flutter; diganti grep lint + widget test + audit manual |
| Screenshot & uji perangkat Android fisik | Screenshot emulator/perangkat & 7 pertanyaan §2.7 | **BELUM TERVERIFIKASI** | Tidak ada perangkat fisik terhubung (`adb devices` kosong) |
| `flutter build apk --release` (tanpa `key.properties`) | Pengaman signing key release | **PASS** (dibatalkan eksplisit) | `Release build dibatalkan: android/key.properties tidak ditemukan` |
