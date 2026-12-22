# Audit Fitur & Reproduksi Bug (`docs/feature-audit.md`)

Diperbarui: **2026-12-22**

## Bagian 1 — Reproduksi Bug "Porsi tercatat" & Protein

| Layar | Langkah Reproduksi | Hasil Salah (Awal) | Hasil Benar (Sesuai Definisi) | Akar Masalah |
| :--- | :--- | :--- | :--- | :--- |
| **Home Dashboard** (`home_dashboard_screen.dart`) | Catat makanan (mis. 100 g Dada Ayam + 1 item "Catat kalori saja") saat mode terukur aktif (berat/tinggi diisi) | Kartu KPI hanya menampilkan `Kalori hari ini` dan `Protein`; `"Porsi tercatat"` **tidak tampil sama sekali** (hanya muncul bila `calorieHiddenMode = true`) | `"Porsi tercatat"` selalu tampil (jumlah entri/porsi makanan tercatat hari ini) di samping kalori & protein | Kondisi `calorieHidden ? 'Porsi tercatat' : 'Kalori hari ini'` menyembunyikan salah satu metrik |
| **Home Dashboard & Nutrisi** (`food_repository.dart`) | Catat item dengan protein `null` (mis. "Catat kalori saja" 250 kkal) | Total protein diam-diam dihitung `0` tanpa jumlah item unknown; di Home tidak ada indikator; di Nutrisi tertulis `'unknown'` | Protein menjumlahkan hanya item diketahui + tanda eksplisit `"1 item tanpa data protein"`, nilai item null tampil `"-"` | `DailyNutritionSummary` hanya menyimpan bool `hasUnknownProtein` tanpa `unknownProteinCount` |
| **Nutrisi / Diary** (`nutrition_screen.dart`) | Tambah makanan dari daftar Rekomendasi saat waktu Sarapan/Makan Malam | Selalu tercatat ke slot `'makan_siang'` | Tercatat ke slot waktu makan sesuai konteks saat ini | Hardcode `mealSlot: 'makan_siang'` |
| **Food Diary Edit** (`food_repository.dart`) | Catat Makanan Saya -> Ubah kalori Makanan Saya -> Edit gramasi entri diary lama | Nilai nutrisi entri lama ikut berubah mengikuti nilai master terbaru | Entri diary lama tetap memakai snapshot nutrisi saat dicatat | `updateDiaryEntryGrams` melakukan query ulang ke tabel `foodItems` yang mutable |
| **Batas Hari / Zona Waktu** (`formatters.dart`) | Catat makan pada pukul `23:30 WIB` atau `00:30 WIB` dengan objek `DateTime` UTC | `dateKey` dapat masuk ke hari yang salah bila input `DateTime` bertipe UTC | `IdFormatters.dateKey` selalu mengonversi ke `.toLocal()` | Tidak ada normalisasi `.toLocal()` pada `IdFormatters.dateKey` |
| **Agregasi Lintas Layar** | Catat/edit/hapus makan di Nutrisi lalu kembali ke Home | Home & Nutrisi memanggil `FoodRepository.aggregateEntries` terpisah | Satu sumber kebenaran `dailyNutritionSummaryProvider(dateKey)` yang reaktif (Drift Stream) | Tidak ada provider agregasi tunggal |

### Definisi Resmi (Single Source of Truth)
- **Porsi tercatat**: jumlah entri/porsi makanan yang tercatat pada `dateKey` lokal hari ini (`entries.length`).
- **Protein**: jumlah `protein_g` (disimpan sebagai integer `proteinGX10`, dibagi 10) dari entri yang datanya diketahui; entri dengan `proteinGX10 == null` **tidak dihitung sebagai 0** dan dilaporkan eksplisit sebagai `unknownProteinCount` (`"n item tanpa data protein"`).

---

## Bagian 2 — Audit Semua Fitur Aplikasi

| Fitur | Langkah Uji | Hasil Awal | Akar Masalah | Perbaikan | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Onboarding** (`onboarding_screen.dart`) | Isi usia, jenis kelamin, kondisi tubuh, lewati berat/tinggi | Berfungsi | - | Selaraskan token warna & label UI Money Flow/taste-skill | **PASS** |
| **Profil** (`profile_screen.dart`) | Ubah kondisi tubuh, berat/tinggi, sembunyikan kalori | **PARTIAL** | Tidak ada pengaturan **Target sendiri vs Otomatis** | Tambah dialog & kartu Sumber target (Otomatis / Target sendiri) | **PASS** |
| **Kalkulator & "Mengapa angka ini?"** | Cek BMR/TDEE/makro/safety floor | Berfungsi, tapi tidak menampilkan sumber target custom | Tidak ada field `targetSource` | Tampilkan `targetSource` (`Otomatis` / `Target sendiri`) & pembanding | **PASS** |
| **Food Database & Diary** | Tambah, edit, hapus, salin kemarin, resep, kalori saja | **FAIL** (lihat Bagian 1) | `unknownProteinCount`, snapshot edit, UTC `dateKey`, hardcode `makan_siang` | Perbaiki di `food_repository.dart`, `formatters.dart`, `nutrition_screen.dart` | **PASS** |
| **Makanan Saya** | CRUD, validasi 4/4/9, hapus | Berfungsi | Snapshot edit di diary | Terlindungi setelah perbaikan `updateDiaryEntryGrams` | **PASS** |
| **Kalori dari Foto** | Offline fallback + mock AI online + koreksi porsi | Berfungsi (`on-device TFLite` BLOCKED) | Tidak ada model TFLite berlisensi | Pertahankan jalur offline fallback + AI opsional | **PARTIAL** |
| **Rekomendasi Makan & Remaining** | Sisa kalori/protein, filter alergi, tanpa masak | Berfungsi | Pakai agregasi terpisah | Hubungkan ke `dailyNutritionSummaryProvider` & target aktif | **PASS** |
| **Meal Planner** | Buat rencana 1/7 hari, ganti menu, konfirmasi `actual` | Berfungsi | - | Terverifikasi di `routine_and_ui_test.dart` | **PASS** |
| **Latihan (Library, Gym, Logger)** | 40 variasi gerakan, rotasi, recovery 48h, nyeri, auto-save | Berfungsi | - | Terverifikasi | **PASS** |
| **Opsi Olahraga & WHO** | 7 kategori olahraga, log non-gym, progres WHO | Berfungsi | - | Terverifikasi | **PASS** |
| **Workday Mode & Rutinitas** | 10 mode harian, deskripsi, swap, skip + alasan | Berfungsi | Notifikasi belum terjadwal `jam - 5 menit` | Tambah penjadwalan `zonedSchedule` + ID deterministik + batal otomatis | **PASS** |
| **Hidrasi, Tidur, Progress** | Tambah +250/+600 ml, tidur, ukuran tubuh, grafik | Berfungsi | - | Tambah pintasan cepat di Home & selaraskan UI | **PASS** |
| **Dashboard (Home)** | Ringkasan hari ini, KPI, pintasan, rutinitas | **PARTIAL** | Porsi tercatat tersembunyi, tanpa grid pintasan 2x3, tanpa notifikasi in-app | Redesign sesuai Money Flow × taste-skill & hubungkan ke stream tunggal | **PASS** |
| **Notifikasi 5 Menit** | Jadwalkan, edit jam, selesai/lewati/hapus, izin ditolak | **FAIL** | Hanya `showImmediateReminder`, tanpa `zonedSchedule`, timezone, atau boot receiver | Bangun `RoutineNotificationScheduler` + `InAppNotifications` + Pengaturan lead time | **PASS** |
| **AI Assistant** | Mode off / local-only / API + guardrail | Berfungsi | - | Red-team test lulus | **PASS** |
| **Pengaturan, Backup/Restore, Ekspor CSV** | Ekspor CSV, backup JSON SHA-256, PIN, hapus ganda | Berfungsi | Belum ada pengaturan notifikasi rutinitas | Tambah bagian Notifikasi Rutinitas & status alarm tepat | **PASS** |
| **Ikon Launcher** | Adaptive icon Android | **PARTIAL** | Masih ikon default Flutter | Generate ikon adaptive teal ChadRoutine + splash background selaras | **PASS** |
