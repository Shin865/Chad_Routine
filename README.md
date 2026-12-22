# Personal Health & Muscle Coach

Aplikasi Android **offline-first** (Flutter + Dart + SQLite/Drift) untuk membantu perencanaan kesehatan harian, pencatatan nutrisi prioritas pangan Indonesia, hidrasi, tidur, progres tubuh, dan program latihan otot pemula (rumah & gym).

- **Tanpa login, tanpa cloud, tanpa langganan.** Semua data tersimpan lokal di perangkat Anda.
- **Bahasa Indonesia**, mata uang **IDR** (integer).
- **Media latihan offline** (gambar statis lokal berlisensi CC0 1.0, tanpa video & tanpa unduhan saat runtime).

---

## Unduh & Pasang Aplikasi (Android APK)

1. Buka halaman **[Releases](https://github.com/Shin865/Chad_Routine/releases/latest)** di repository GitHub ini.
2. Unduh file `PersonalHealthMuscleCoach-v*.apk` terbaru (dan opsional `.sha256` untuk verifikasi integritas file).
3. Di ponsel Android, buka file `.apk` yang telah diunduh.
4. Jika diminta, izinkan **"Install dari sumber tidak dikenal / Install unknown apps"** untuk browser atau file manager Anda.
5. Tekan **Install**, lalu buka aplikasi **Personal Health & Muscle Coach**.

> **Catatan Update**: Untuk memperbarui ke versi lebih baru, cukup install APK rilis terbaru di atas versi lama **tanpa uninstall** agar data lokal Anda tetap aman.

---

## Fitur Utama

- **Onboarding & Profil Tubuh Netral**: Pilihan kondisi tubuh (*Ingin menambah berat badan/massa otot*, *Merasa sudah sesuai*, *Ingin mengurangi lemak tubuh*), berat/tinggi opsional (mode tanpa angka kalori), gerbang keselamatan (usia ≥18, kondisi medis, BMI <18,5).
- **Kalkulator Deterministik**: BMR Mifflin-St Jeor, TDEE, target kalori (batas aman 1.500 kkal L / 1.200 kkal P), makro, serat, hidrasi, serta layar **"Mengapa Angka Ini?"**.
- **Database Pangan & Food Diary**: Seed makanan Indonesia + impor CSV lokal (TKPI/lainnya), input makanan sendiri CRUD, entri cepat *"Catat kalori saja"*, 6 waktu makan, resep multi-bahan, nilai tidak diketahui disimpan sebagai `null` (bukan `0`).
- **Rekomendasi Makanan & Meal Planner**: Filter alergi/anggaran/tanpa masak, ganti menu dari rutinitas dengan selisih nutrisi vs semula.
- **Estimasi Kalori dari Foto (Opsional)**: Jalur offline manual dengan panduan porsi visual + jalur AI online opsional (dengan persetujuan eksplisit & koreksi wajib pengguna).
- **Latihan Otot & Olahraga**: 40 variasi gerakan (10 kelompok otot), program Full Body A/B, rekomendasi gym deterministik (recovery 48 jam, filter nyeri/peralatan/durasi), 7 kategori olahraga & progres mingguan WHO (150–300 mnt + ≥2 hr kekuatan).
- **Rutinitas Harian ("Garis Hari")**: Deskripsi langkah konkret, status `planned`/`completed`/`partial`/`skipped`/`rescheduled`, ganti alternatif, lewati dengan alasan wajib, template per mode kerja (kantor, WFH, lembur, shift, libur, Ramadan).
- **Hidrasi, Tidur, Progres & Keamanan**: Grafik tren rata-rata bergerak, kekuatan latihan, statistik alasan lewati, ekspor CSV, backup/restore JSON tervalidasi SHA-256, PIN lokal, dan Asisten AI opsional dengan guardrails.

---

## Pengembangan Lokal (Developer)

### Prasyarat
- Flutter `3.24.5` (`stable`) / Dart `3.5.4`
- Java JDK `17`
- Android SDK (`compileSdk 35`)

### Menjalankan & Menguji
```powershell
flutter pub get
.\scripts\health_check.ps1
```

### Build APK Debug
```powershell
.\scripts\build_apk.ps1 -Mode debug
```

### Membuat Rilis GitHub (APK Release)
Lihat panduan lengkap signing keystore & GitHub Secrets di [docs/APK_RELEASE.md](docs/APK_RELEASE.md).

---

## Dokumentasi Lainnya
- [Arsitektur](docs/ARCHITECTURE.md)
- [Skema Database](docs/DATABASE_SCHEMA.md)
- [Perhitungan Nutrisi](docs/NUTRITION_CALCULATIONS.md)
- [Sumber Data Pangan](docs/FOOD_DATA_SOURCES.md)
- [Sistem Latihan](docs/WORKOUT_SYSTEM.md)
- [Atribusi Media](docs/MEDIA_ATTRIBUTION.md)
- [Keselamatan Kesehatan](docs/HEALTH_SAFETY.md)
- [Privasi & Keamanan](docs/PRIVACY.md)
- [Panduan Pengguna](docs/USER_GUIDE.md)
- [Status Implementasi](docs/IMPLEMENTATION_STATUS.md)
