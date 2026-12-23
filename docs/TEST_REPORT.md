# Laporan Pengujian (Test Report)

Dieksekusi pada lingkungan teraudit (`Flutter 3.24.5`, `Dart 3.5.4`).

| Pengujian | Cakupan | Hasil | Bukti |
| :--- | :--- | :--- | :--- |
| `dart format --output=none --set-exit-if-changed lib test` | Konsistensi format seluruh file Dart | **PASS** (0 changed) | `Formatted 56 files (0 changed)` |
| `flutter analyze` | Analisis statis seluruh codebase | **PASS** (0 issues) | `No issues found!` |
| `node taste-skill/scripts/lint-mobile.mjs lib` | Lint aturan UI mobile (`taste-skill`) | **PASS** (0 FAIL, 48 WARN) | 44× `material-card`, 1× `default-progress`, 3× `uppercase-label` (tidak ada pelanggaran FAIL) |
| `node taste-skill/scripts/contrast.mjs` | Rasio kontras token warna | **PARTIAL** (22 PASS, 1 FAIL) | `.taste-skill/direction.json` diselaraskan ke `#247b50` (sesuai `app_tokens.dart`); 22/23 pasangan lulus, 1 pasangan tepi `positive text on raised` (`#247b50` di `#eeeeee`) terukur `4.5:1` (di bawah `4.50` ketat karena pembulatan) |
| `test/portion_target_notif_test.dart` | Bagian 1 (batas hari lokal, snapshot edit, `unknownProteinCount`), Bagian 3 (target sendiri, tanpa berat/tinggi, `today_only`/`ongoing`, validasi & kembali otomatis), Bagian 4 (lead time 5 mnt, ID deterministik, skip waktu lewat, rolling 7 hari), Migrasi DB v3->v4, Widget test refresh `HomeDashboardScreen` | **PASS** (5/5) | `All tests passed!` |
| `test/routine_and_ui_test.dart` | Rutinitas deskripsi jelas & swap, Skip alasan wajib & aturan deterministik, Ganti menu makan & actual logging, 40 gerakan (10 otot × ≥4 variasi), Migrasi DB v2->v3, Widget test `textScale 1.3` + `disableAnimations` | **PASS** (6/6) | `All tests passed!` |
| `test/repro_progress_test.dart` | Regresi Progress (kosong, 1 data, banyak data + parsial null + nilai sama, BMI aman) | **PASS** (4/4) | `All tests passed!` |
| `test/custom_food_and_photo_test.dart` | Validasi makanan sendiri, Makanan Saya CRUD, snapshot riwayat, kalori saja, estimasi foto | **PASS** (2/2) | `All tests passed!` |
| `test/gym_and_sport_test.dart` | Rekomendasi Gym deterministik, Opsi Olahraga & WHO progress, Migrasi DB v1->v2 | **PASS** (3/3) | `All tests passed!` |
| `test/golden_nutrition_test.dart` | 7 kasus golden dataset BMR/TDEE/makro/safety floor/BMI/mode porsi | **PASS** (7/7) | `All tests passed!` |
| `test/food_and_recommendation_test.dart` | Seed pangan, unknown vs 0, CSV import, CRUD diary, resep, rekomendasi | **PASS** (3/3) | `All tests passed!` |
| `test/workout_and_wellness_test.dart` | 10 kelompok otot, overload aman, auto-save, reschedule, tidur, red-team AI, backup/restore | **PASS** (5/5) | `All tests passed!` |
| `test/widget_test.dart` | UI Onboarding kondisi tubuh netral dan input berat/tinggi opsional | **PASS** (1/1) | `All tests passed!` |
| **Total `flutter test`** | Seluruh unit, integrasi, migrasi, & widget test | **PASS (35/35)** | `00:05 +35: All tests passed!` |
| `flutter build apk --release` | Build release APK tertandatangani (`android/key.properties`) | **PASS** | `build\app\outputs\flutter-apk\app-release.apk` (32.61 MB, SHA-256 `387363E6765BA8A7B634017A1C472F8AB0320B6AD1987C50A219271BB5F30200`) |
| `taste-skill/scripts/shots.mjs` & uji perangkat Android fisik | Screenshot 360×800 / 412×915 font scale 1.0 & 1.5, uji manual notifikasi & offline di perangkat nyata | **BELUM TERVERIFIKASI** | Tidak ada perangkat fisik terhubung (`adb devices` kosong) |
