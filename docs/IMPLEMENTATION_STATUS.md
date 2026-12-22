# Status Implementasi (Implementation Status)

Terakhir diperbarui: **UI/UX `achromatic-ledger`, Rutinitas & Skip Alasan, Ganti Menu, 40 Variasi Gerakan, Migrasi DB v3**

| Modul / Ruang Lingkup | Status | Bukti | Catatan & Fallback |
| :--- | :--- | :--- | :--- |
| **UI/UX (`achromatic-ledger` seed `457330982`)** | **PASS** (screenshot **BELUM TERVERIFIKASI**) | `docs/ui-checklist.md`, `app_tokens.dart`, `app_theme.dart` (Geist TTF + tabular figures), `state_views.dart`, `home_dashboard_screen.dart` ("Garis hari") | `inspect.mjs` web tidak berlaku untuk Flutter; grep lint `lib/` bersih; widget test `textScale 1.3` + `disableAnimations` lulus. |
| **Rutinitas Harian (Deskripsi + Swap + Template)** | **PASS** | `routine_repository.dart`, `home_dashboard_screen.dart`, `test/routine_and_ui_test.dart` | Deskripsi konkret, swap asal->pengganti + alasan, template per mode, tanpa target ganda. |
| **Lewati (Skip) dengan Alasan Wajib & Aturan** | **PASS** | `skip_reason_sheet.dart`, `routine_repository.dart`, `progress_screen.dart` | 11 alasan wajib, 3 tindak lanjut, aturan nyeri/lelah/sibuk/tidak nafsu makan berulang, statistik 7 hari. |
| **Ganti Menu Makan dari Rencana Rutinitas** | **PASS** | `meal_planner_repository.dart`, `home_dashboard_screen.dart`, `test/routine_and_ui_test.dart` | Alternatif deterministik patuh alergi/anggaran, selisih nutrisi vs baseline, konfirmasi `actual` tanpa hitung ganda. |
| **Latihan & Gerakan Lebih Beragam (40 Gerakan)** | **PASS** | `exercise_seed_service.dart`, `workout_repository.dart`, `workout_planner_service.dart`, `workout_screen.dart` | 10 kelompok otot × 4 variasi, rotasi tidak monoton, filter otot/alat/level/favorit, 11 gerakan bergambar CC0 + 29 teks (PARTIAL). |
| **Migrasi Database Drift v1 -> v2 -> v3** | **PASS** | `app_database.dart`, `test/gym_and_sport_test.dart`, `test/routine_and_ui_test.dart` | Data lama v1 dan v2 terbukti aman setelah upgrade ke v3. |
| **Tes & Build APK** | **PARTIAL** | `flutter test` (**30/30 lulus**), `flutter analyze` (0 issues), `build\app\outputs\flutter-apk\app-debug.apk` | Release APK diblokir aman tanpa `android/key.properties`; perangkat fisik belum terhubung (`adb devices` kosong). |
