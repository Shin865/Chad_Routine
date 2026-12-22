# Panduan Pengguna & Pengembang (User & Developer Guide)

## Panduan Singkat Pengguna
1. **Onboarding**: Isi usia, jenis kelamin (untuk rumus), aktivitas, dan kondisi tubuh saat ini. Berat & tinggi bersifat opsional (jika kosong, mode tanpa angka kalori aktif).
2. **Home (ChadRoutine)**: Pantau kartu utama sisa kalori, protein, dan **Porsi tercatat** hari ini; gunakan dua tombol aksi cepat (*Catat makanan* / *Mulai latihan*) atau grid pintasan 2×3 (*Rutinitas, Hidrasi, Tidur, Progres, Latihan, Rencana*). Ketuk ikon lonceng di kanan atas untuk melihat daftar cadangan pengingat rutinitas dalam aplikasi.
3. **Nutrisi**: Catat 6 waktu makan, cari makanan Indonesia, tambah makanan sendiri, gunakan porsi rumah tangga (centong/potong/gelas), impor CSV TKPI lokal, atau buka *Meal Planner*. Nilai nutrisi yang tidak diketahui ditandai `-` (bukan `0`) dan dirangkum dengan label seperti `1 item tanpa data protein`.
4. **Target Sendiri (Profil -> Target nutrisi)**: Pilih *Otomatis* (dihitung aplikasi) atau *Target sendiri* (kalori & protein harian, berlaku hari ini saja atau seterusnya). Karbohidrat/lemak yang dikosongkan dihitung otomatis dari sisa energi (4/4/9). Tetap berfungsi meskipun berat/tinggi tidak diisi. Anda dapat kembali ke target otomatis kapan saja.
5. **Pengingat Rutinitas 5 Menit (Profil -> Pengaturan)**: Aktifkan atau nonaktifkan pengingat rutinitas terjadwal dan pilih waktu jeda (**5 / 10 / 15 menit** sebelum jadwal). Notifikasi otomatis dijadwalkan untuk 7 hari ke depan dan dibatalkan bila rutinitas selesai, dilewati, diganti, atau dihapus.
6. **Latihan**: Pilih program Full Body A/B (atau mode ringkas 20/30/45/60 menit), lihat gambar posisi awal/akhir yang dapat di-zoom, dan catat set/repetisi/beban/RPE.
7. **Progres & Profil**: Catat hidrasi, tidur, pengukuran tubuh, cek *"Mengapa angka ini?"* (menampilkan sumber target: *Otomatis* vs *Target sendiri*), ekspor CSV, atau buat backup JSON.

## Keterbatasan Diketahui (Known Limitations)
- **Data TKPI Kemenkes (`panganku.org`)**: Portal resmi tidak menyediakan unduhan massal CSV/JSON atau API publik; aplikasi menyediakan seed awal berlabel estimasi dan fitur **Impor CSV oleh pengguna**.
- **Pengenalan Makanan dari Foto (On-Device)**: Model TFLite makanan Indonesia berlisensi terbuka belum tersedia (**BLOCKED**); jalur fallback manual dan AI online opsional berpersetujuan tetap berfungsi.
- **Media Latihan**: Menggunakan ilustrasi diagram statis CC0 lokal (11 gerakan bergambar, 29 gerakan teks saja).
- **Perangkat Fisik Android**: Jika tidak ada perangkat Android yang terhubung saat build, uji instalasi dan screenshot di perangkat nyata berstatus **BELUM TERVERIFIKASI**.
- **Pengingat Lokal & Hemat Baterai Vendor**: Pada beberapa merek ponsel Android dengan penghemat baterai agresif (mis. Xiaomi/MIUI, Oppo, Vivo), notifikasi terjadwal dapat tertunda bila aplikasi dibatasi di latar belakang atau izin *Alarm & pengingat* tidak aktif.
