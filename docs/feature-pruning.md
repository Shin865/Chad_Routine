# Audit Pemangkasan Fitur (Feature Pruning)

Prinsip: satu putaran inti offline — **Rencana hari ini → Lakukan → Catat → Lihat progres**.  
**Penting**: Seluruh tabel & migrasi Drift (`app_database.dart`, `schemaVersion = 4`) **dipertahankan** agar pengguna lama tidak kehilangan data dan backup lama tetap dapat direstore.

| Fitur | Dipakai di putaran inti? | Bukti pemakaian | Keputusan | Dampak data | Izin / paket terkait |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Kalori dari foto / kamera** (`photo_calorie_screen.dart`, `photo_calorie_estimator_service.dart`) | Tidak | Hanya jalur opsional; menambah beban UX & privasi | **HAPUS** (UI, kode, route) | Riwayat diary lama tetap terbaca (`estimatedKcalMin/Max`) | Hapus `image_picker` (tidak lagi dipakai di UI mana pun) |
| **AI Health Assistant online** (`ai_assistant_screen.dart`, `ai_assistant_service.dart`) | Tidak | Memerlukan API key eksternal & izin `INTERNET` | **HAPUS** (UI, kode, route) | Tabel `consent_records` tetap ada (deprecated) | Hapus `dio` & izin `INTERNET` dari `AndroidManifest.xml` |
| **Foto progres tubuh** (`ImagePicker` di `progress_screen.dart`) | Tidak | Keluhan kamera tidak diperlukan | **HAPUS** (tombol pilih foto) | Kolom `photoPath` di `body_measurements` tetap ada (nullable) | Hapus `image_picker` |
| **Meal planner mingguan** (`meal_planner_screen.dart`) | Tidak | Terlalu kompleks; cukup saran 1–3 menu per waktu makan di tab Makan | **HAPUS** dari navigasi utama (file rute dilepas) | Tabel `meal_plan_items` tetap ada (deprecated) | Tidak ada |
| **Pelacak vitamin & mineral terpisah** (tab `Mikronutrien` di `progress_screen.dart`) | Tidak | Menambah kerumitan dan tab berlebih | **HAPUS** tab dari UI | Tidak ada tabel terpisah yang dihapus | Tidak ada |
| **Template rutinitas Ramadan/shift/lembur/lapangan** | Tidak | Keluhan terlalu banyak template tidak sesuai hari normal | **PANGKAS** ke 2 template saja: **Hari kerja** (maks 7 item) & **Libur** (maks 5 item) | Data rutinitas lama pengguna tidak dihapus | Tidak ada |
| **Slot 6 waktu makan (snack pagi/sore/malam terpisah)** | Tidak | Terlalu banyak slot | **PANGKAS** ke **3 makan utama + 1 camilan opsional** | Data lama tetap terbaca sebagai *Camilan* | Tidak ada |
| **Hari ini / Rutinitas** (`home_dashboard_screen.dart`, `routine_screen.dart`) | **Ya** | Putaran inti | **PERTAHANKAN** (gabung ringkas di Home 4-tab) | Tidak ada | `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED` |
| **Catat makanan + Makanan Saya + Target sendiri** | **Ya** | Putaran inti | **PERTAHANKAN** | Tidak ada | Tidak ada |
| **Hidrasi (1 kartu, 3 tombol cepat, 4 pengingat/hari)** | **Ya** | Putaran inti | **PERTAHANKAN** | Tidak ada | `POST_NOTIFICATIONS` |
| **Latihan + Rekomendasi Gym + Panduan Alat + Logger** | **Ya** | Putaran inti | **PERTAHANKAN & PERLUAS** | Tambah katalog panduan alat gym (statis terstruktur) | Tidak ada |
| **Progres (Berat, Lingkar, Kekuatan, Tidur, Hidrasi)** | **Ya** | Putaran inti | **PERTAHANKAN** | Tidak ada | Tidak ada |
| **Onboarding, Profil, Pengaturan, Backup/Restore, PIN** | **Ya** | Kebutuhan dasar & keamanan data | **PERTAHANKAN** (diakses lewat avatar/ikon kanan atas) | Tidak ada | `flutter_secure_storage`, `shared_preferences` |
| **Ekspor CSV** (`settings_screen.dart`) | Sekunder | Sudah berjalan baik & offline | **PERLU KEPUTUSAN PEMILIK** (dipertahankan di Pengaturan) | Tidak ada | `csv` |
