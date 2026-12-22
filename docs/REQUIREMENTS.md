# Spesifikasi Kebutuhan (Requirements)

Dokumen ini memisahkan kebutuhan **Rilis 1 (MVP)** dan **Rilis Lanjutan (Rilis 2 & 3)** untuk aplikasi **Personal Health & Muscle Coach**.

## 1. Batasan & Keputusan Produk Tetap
- **Platform**: Android (APK), Flutter + Dart, SQLite + Drift, Riverpod, GoRouter, `fl_chart`, `flutter_local_notifications`, `flutter_secure_storage`, `shared_preferences`, `dio` (opsional).
- **Arsitektur**: Single user, local-first, 100% offline untuk semua fungsi inti.
- **Lokal**: Bahasa Indonesia, mata uang IDR (disimpan sebagai integer), data pangan prioritas Indonesia, pengguna dewasa (≥18 tahun), level beginner, latihan rumah & gym.
- **Media Latihan**: Tanpa video; hanya gambar lokal di `assets/exercises/`.
- **Tanpa**: Login, cloud sync, langganan berbayar.

## 2. Rilis 1 — MVP (Fase 0–4 + Dashboard Dasar)
1. **Profil & Kondisi Tubuh Opsional (Fase 2)**:
   - Onboarding bertahap: usia, jenis kelamin biologis (untuk rumus), tujuan, tingkat aktivitas, pilihan kondisi tubuh saat ini (*"Ingin menambah berat badan/massa otot"*, *"Merasa sudah sesuai"*, *"Ingin mengurangi lemak tubuh"*) — opsional & dapat dilewati.
   - Berat badan dan tinggi badan **opsional**: jika kosong, aktifkan **mode tanpa angka kalori** (berbasis porsi & kebiasaan).
   - Gerbang keselamatan: usia <18 atau kondisi pengecualian (hamil, menyusui, penyakit ginjal, diabetes, jantung, riwayat gangguan makan, cedera berat) menonaktifkan target kalori otomatis dan mengarahkan ke tenaga kesehatan.
   - BMI sangat rendah (<18,5) menonaktifkan defisit otomatis dan memberi peringatan keselamatan.
   - Layar *"Mengapa angka ini?"* menjelaskan rumus, faktor aktivitas, dan versi formula.
2. **Database Pangan & Food Diary (Fase 3)**:
   - Seed awal pangan Indonesia berlabel sumber + fitur impor CSV pengguna.
   - Porsi rumah tangga Indonesia (centong, potong, gelas, mangkuk, sendok) dan rentang estimasi makanan warung/restoran.
   - Pencarian cepat offline, diary 6 waktu makan (Sarapan, Snack Pagi, Makan Siang, Snack Sore, Makan Malam, Snack Malam).
   - Tambah/edit/hapus, favorit, kombinasi tersimpan, salin hari sebelumnya, resep multi-bahan per porsi.
   - Nilai `unknown` (`NULL`) tidak dianggap `0`.
3. **Sisa Nutrisi, Rekomendasi Makanan, Meal Planner (Fase 4)**:
   - Hitung sisa kalori, protein, karbohidrat, lemak, serat; kelebihan tampil sebagai deviasi netral (bukan merah/hukuman).
   - Mesin rekomendasi deterministik minimal 3 alternatif dari database nyata, filter alergi/pantangan, anggaran IDR, waktu masak.
   - Penanganan khusus kalori sisa kecil vs protein kurang banyak (penjelasan kompromi).
   - Meal planner harian & mingguan yang dapat diganti dan dihitung ulang.
4. **Dashboard Dasar**:
   - Menampilkan ringkasan hari ini: Apa yang harus dilakukan, Sudah selesai, Masih tersisa, Rekomendasi berikutnya.

## 3. Rilis 2 — Latihan, Rutinitas, Hidrasi, Tidur, Progres & Laporan (Fase 5–8)
1. **Muscle Building & Workout Logger (Fase 5)**:
   - 10 kelompok otot (dada, punggung, bahu, biseps, triseps, core, kuadrisep, hamstring, glute, betis) untuk mode Home & Gym.
   - Gambar statis lokal yang dapat di-zoom + langkah bernomor + layar Atribusi Media.
   - Program beginner full body 3 hari/minggu (A/B bergantian) + hari recovery/jalan.
   - Penyesuaian waktu (mis. sesi 20 menit) & pengaman nyeri/cedera.
   - Auto-save sesi berjalan agar tidak hilang saat aplikasi ditutup.
   - Progressive overload berbasis aturan aman.
2. **Workday Mode & Daily Routine (Fase 6)**:
   - Mode harian (kantor, lapangan, WFH, shift, lembur, perjalanan, waktu terbatas) tanpa mengubah profil permanen.
   - Status kegiatan (`planned`, `completed`, `partial`, `skipped`, `rescheduled`), dukungan puasa/Ramadan dan shift.
   - Notifikasi lokal kontekstual (`POST_NOTIFICATIONS` Android 13+).
3. **Hidrasi, Tidur, Progres Tubuh (Fase 7)**:
   - Log hidrasi (ml/gelas), tidur (waktu tidur/bangun, durasi, kualitas), progres tubuh (berat, lingkar, tren rata-rata bergerak).
   - Referensi mikronutrien menurut usia/jenis kelamin tanpa klaim defisiensi dari data harian.
4. **Dashboard Lengkap & Laporan (Fase 8)**:
   - Laporan harian/mingguan/bulanan dengan indikator kelengkapan data (hari tanpa log tidak dianggap 0).

## 4. Rilis 3 — AI Opsional, Backup, Keamanan & Rilis APK (Fase 9–12)
1. **AI Assistant Opsional (Fase 9)**:
   - Mode mati total / local-only / API eksternal dengan persetujuan eksplisit & API key di `flutter_secure_storage`.
   - Tidak menghitung/mengubah angka mesin deterministik; red-team test suite.
2. **Pengaturan, Backup & Keamanan (Fase 10)**:
   - Ekspor CSV, backup & restore tervalidasi (opsional enkripsi kata sandi), kunci PIN opsional, hapus data konfirmasi ganda.
3. **Tes Menyeluruh & Rilis APK (Fase 11–12)**:
   - Unit, integrasi, UI/widget, regresi, `flutter analyze`, build APK debug & release dengan signing aman.
