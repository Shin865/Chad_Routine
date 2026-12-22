# Inventarisasi UI & Checklist Desain (`achromatic-ledger`)

## 1. Gaya yang Dipilih (`draw.mjs --app`)
- **Nama Gaya**: `achromatic-ledger` (light) · **Seed**: `457330982`
- **Alasan Pemilihan**: Cocok untuk pemantauan sekilas harian & sesi pendek pencatatan nutrisi/latihan dengan angka yang jujur, tanpa warna krom yang mengganggu fokus data.
- **Redraw**: Tidak ada redraw.
- **Konflik Prompt vs `SKILL.md` / `app-screens.md`**:
  - `SKILL.md` & `app-screens.md` dirancang untuk web (1440px desktop sidebar + `lint.mjs`/`inspect.mjs`). Pada Flutter Android, navigasi dilipat menjadi bottom navigation bar 5 tujuan (`app-screens.md §12 The phone`), dan `lint.mjs`/`inspect.mjs` tidak dapat dijalankan pada Dart/Flutter (diganti pemeriksaan grep otomatis pada `lib/` + screenshot emulator + 7 pertanyaan kritik §2.7).
  - `app-screens.md §3.2` menyarankan pill abu netral untuk item navigasi aktif tanpa warna aksen; pada Flutter `NavigationBar`, `indicatorColor` disetel ke `--active` (`#eeeeee`) dan ikon outline abu.

## 2. Identitas Produk ("Give the product a face")
- **Face yang dipilih**: *The one chart hue (`#1d5fbf` Cobalt Blue) on the screen's main data element* (garis hari, progres nutrisi utama, seri grafik utama) dengan krom monokrom (`#0a0a0a` / `#f8f8f8` / `#ffffff`) dan font **Geist** lokal.
- **Tanda / Monogram Produk**: Simbol vektor/ikon garis sederhana berbentuk pulse/barbel minimal dalam warna aksen `#1d5fbf` + nama **"Personal Health & Muscle Coach"** di header Home.
- **Elemen Khas Aplikasi**: **"Garis Hari" (Daily Timeline Strip)** di Home — menampilkan jadwal 24 jam dengan status `planned` / `completed` / `partial` / `skipped` / `rescheduled` dan penanda waktu `'sekarang'` 1px berwarna aksen `#1d5fbf`.
- **Satu Hue Data Utama**: `#1d5fbf` (Cobalt Blue, ~3% piksel layar).
- **Bahasa Domain**: *"Protein masih kurang 45 g"*, *"Latihan Full Body A hari ini"*, *"Belum ada catatan makan hari ini"* (tanpa kata generik *"Items/Records/Status"*).

## 3. Pertanyaan & Temuan Per Layar Utama (`app-screens.md §2.1-2.2`)

| Layar | Objek & Pekerjaan Pengguna | Satu Pertanyaan Layar | Satu Temuan (Baris Bawah Judul) |
| :--- | :--- | :--- | :--- |
| **Home** (`home_dashboard_screen.dart`) | Rutinitas harian, target kalori/protein, hidrasi, latihan hari ini. Pekerjaan: catat cepat, tandai selesai/ganti/lewati rutinitas. | *"Apa yang masih harus saya lakukan hari ini?"* | Mis. *"Protein masih kurang X g · Y rutinitas menunggu"* |
| **Nutrisi** (`nutrition_screen.dart`) | 6 waktu makan, food diary, makanan saya, rekomendasi sisa nutrisi. Pekerjaan: catat makan, input sendiri, estimasi foto. | *"Berapa sisa nutrisi dan apa yang sebaiknya saya makan?"* | Mis. *"Sisa X kkal · Protein kurang Y g"* |
| **Latihan** (`workout_screen.dart`) | Program Full Body A/B, rekomendasi gym, pustaka 10 otot, logger aktif. Pekerjaan: mulai latihan, catat set/beban/nyeri, ganti gerakan. | *"Latihan apa yang harus saya lakukan hari ini?"* | Mis. *"Program A/B siap · X otot dalam pemulihan 48 jam"* |
| **Progres** (`progress_screen.dart`) | Hidrasi, tidur, pengukuran tubuh, kekuatan latihan, laporan alasan lewati. Pekerjaan: catat ukuran, pantau tren jujur. | *"Bagaimana tren kesehatan dan kekuatan saya?"* | Mis. *"Rata-rata 3 ukur terakhir: X kg"* atau *"Belum ada data tren"* |
| **Profil** (`profile_screen.dart`) | Profil tubuh, target nutrisi, mode kerja, pengaturan. Pekerjaan: ubah kondisi tubuh, buka *"Mengapa angka ini?"*, backup. | *"Apakah target dan profil saya sudah sesuai?"* | Mis. *"Mode Terukur / Mode Tanpa Angka Kalori aktif"* |

## 4. Checklist Semua Layar, Dialog & Bottom Sheet

- [x] `lib/core/router/app_router.dart` — Shell `NavigationBar` 5 tab (pill `#eeeeee`, ikon outline abu)
- [x] `lib/features/dashboard/presentation/home_dashboard_screen.dart` — Home + WorkdayModeSheet + RoutineSwapSheet + SkipReasonSheet + MealSwapSheet + CustomRoutineDialog
- [x] `lib/features/nutrition/presentation/nutrition_screen.dart` — Nutrisi + FoodSearchSheet + PortionPickerDialog + EditGramsDialog + AddCustomFoodDialog + QuickCalorieDialog + MyFoodsSheet + CsvImportDialog + RecipeDialog
- [x] `lib/features/nutrition/presentation/meal_planner_screen.dart` — MealPlanner + SwapMenuDialog
- [x] `lib/features/nutrition/presentation/photo_calorie_screen.dart` — Estimasi Foto + ManualAddFoodSheet
- [x] `lib/features/workout/presentation/workout_screen.dart` — Latihan (Program, Rekomendasi Gym, Pustaka 10 Otot, Riwayat) + ExerciseDetailDialog + SwapExerciseDialog
- [x] `lib/features/workout/presentation/sport_options_screen.dart` — Pilih Olahraga + Log/ScheduleDialog
- [x] `lib/features/workout/presentation/media_attribution_screen.dart` — Atribusi Media
- [x] `lib/features/wellness/presentation/progress_screen.dart` — Progres (Hidrasi, Tidur, Tubuh, Kekuatan, Statistik Alasan Lewati, Mikronutrien) + SleepDialog + BodyMeasurementDialog + DeleteConfirmDialog
- [x] `lib/features/onboarding_profile/presentation/onboarding_screen.dart` — Onboarding (label di atas field, tanpa hero banner)
- [x] `lib/features/onboarding_profile/presentation/profile_screen.dart` — Profil + EditProfileSheet
- [x] `lib/features/onboarding_profile/presentation/why_this_number_screen.dart` — Mengapa Angka Ini?
- [x] `lib/features/ai_assistant/presentation/ai_assistant_screen.dart` — Asisten AI Opsional
- [x] `lib/features/settings_backup/presentation/settings_screen.dart` — Pengaturan, Backup, PIN + RestoreDialog + PinDialog + DeleteAllConfirmDialogs
