# Sistem Latihan & Progressive Overload (Workout System)

## 1. Cakupan 10 Kelompok Otot (40 Variasi)
Database latihan mencakup 10 kelompok otot: `dada`, `punggung`, `bahu`, `biseps`, `triseps`, `core`, `kuadrisep`, `hamstring`, `glute`, dan `betis` (masing-masing minimal 4 variasi di level beginner hingga menengah) untuk mode **Rumah** (bodyweight, dumbbell, resistance band, matras, bench) dan **Gym** (mesin, dumbbell, barbell, kabel, bangku). Tersedia rotasi variasi setara agar sesi Full Body A/B tidak monoton, serta filter otot, alat, level, dan favorit.

## 2. Program Pemula Full Body 3 Hari/Minggu
- Pola bergantian **Full Body A** dan **Full Body B** dengan minimal 1 hari pemulihan di antara sesi kekuatan (atau aktivitas jalan ringan).
- **Sesi Ringkas (20 Menit)**: apabila waktu terbatas, sesi dipadatkan menjadi 3 gerakan utama × 2 set agar tetap konsisten tanpa melewatkan sesi atau menggandakan beban esok hari.
- **Filter Nyeri/Cedera**: input area nyeri otomatis menyaring gerakan terkait dari rekomendasi dan menyarankan evaluasi tenaga kesehatan.

## 3. Aturan Progressive Overload Aman
Kenaikan beban/repetisi hanya disarankan apabila:
1. Seluruh set mencapai target repetisi;
2. Teknik dilaporkan baik (`goodTechnique == true`);
3. Tidak ada laporan nyeri (`painFelt == false`);
4. Durasi tidur tercatat memadai (`>= 6 jam` bila ada log tidur).

## 4. Media Latihan
- Hanya menggunakan **gambar statis lokal** di `assets/exercises/` (tanpa video dan tanpa unduhan runtime).
- Setiap gerakan dilengkapi posisi awal, posisi akhir, zoom (`InteractiveViewer`), langkah bernomor, kesalahan umum, peringatan keselamatan, dan deskripsi aksesibilitas.
