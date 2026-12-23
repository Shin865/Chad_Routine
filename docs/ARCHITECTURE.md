# Arsitektur Aplikasi (Architecture)

## 1. Ringkasan Teknis
**ChadRoutine** (*Personal Health & Muscle Coach*) adalah aplikasi **Android standalone offline-first** berbasis **Flutter + Dart** dengan arsitektur berlapis (*feature-first + clean separation*). Tidak ada backend, web, atau platform desktop yang dibutuhkan.

## 2. Stack & Versi Paket
Lingkungan pengembangan teraudit:
- **Flutter**: `3.24.5` (channel `stable`)
- **Dart**: `3.5.4`
- **Java JDK**: `17.0.20.1`
- **Android SDK**: `compileSdk 35` / `minSdk 21`

Dependensi inti yang digunakan (dipilih sesuai keputusan produk & kompatibilitas Flutter 3.24.5 / Dart 3.5.4):
- `flutter_localizations`: lokalisasi Bahasa Indonesia (`id_ID`).
- `flutter_riverpod`: manajemen state reaktif & dependency injection.
- `go_router`: navigasi deklaratif dengan `StatefulShellRoute` untuk 5 tab utama (`Home`, `Nutrisi`, `Latihan`, `Progres`, `Profil`).
- `drift` + `sqlite3_flutter_libs` + `path_provider` + `path`: database SQLite terketik (*type-safe*) dengan migrasi skema eksplisit (`schemaVersion = 4`).
- `fl_chart`: grafik tren nutrisi, hidrasi, tidur, dan progres tubuh.
- `flutter_local_notifications` + `timezone`: pengingat lokal offline 5/10/15 menit sebelum rutinitas terjadwal (zona waktu lokal WIB/WITA/WIT).
- `flutter_secure_storage`: penyimpanan aman kunci API AI opsional / PIN.
- `shared_preferences`: preferensi UI ringan (mis. opsi sembunyikan angka kalori, mode tampilan, pengaturan pengingat).
- `dio`: klien HTTP **hanya** untuk fitur opsional (AI API eksternal bila diaktifkan pengguna dengan persetujuan eksplisit).
- `intl`: format angka, tanggal, dan mata uang IDR Bahasa Indonesia.
- `csv`: ekspor/impor data pangan & backup CSV.
- `crypto`: hashing PIN / integritas backup SHA-256.
- `image_picker`: memilih foto progres tubuh & foto makanan lokal (kamera kontekstual / galeri tanpa izin penyimpanan luas).

## 3. Struktur Direktori (`lib/`)
```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/            # Token warna, tipografi, spacing, tema tunggal
│   ├── router/           # Konfigurasi GoRouter & navigasi bawah
│   ├── database/         # Drift AppDatabase, tabel, migrasi, DAO
│   ├── utils/            # Formatter IDR/tanggal/angka, konstanta
│   └── widgets/          # Komponen UI bersama (loading, error, empty, badge sumber)
├── features/
│   ├── onboarding_profile/ # Profil, kondisi tubuh, safety screening, layar "Mengapa angka ini?"
│   ├── nutrition/          # Kalkulator deterministik, food database, food diary, meal planner, rekomendasi
│   ├── workout/            # Database latihan, media gambar lokal, program beginner, workout logger
│   ├── routine/            # Workday mode, daily routine planner, pengingat lokal
│   ├── wellness/           # Hidrasi, tidur, progres tubuh, mikronutrien
│   ├── dashboard/          # Dashboard harian & laporan
│   ├── ai_assistant/       # AI hybrid opsional (local-only / off / API dengan guardrails)
│   └── settings_backup/    # Pengaturan, ekspor CSV, backup/restore, PIN, disclaimer
```

## 4. Prinsip Arsitektur
1. **Offline-First**: Seluruh fitur inti membaca/menulis ke SQLite (Drift) lokal. Tidak ada panggilan jaringan wajib.
2. **Deterministik**: Semua perhitungan kalori, makro, sisa nutrisi, rekomendasi, dan progressive overload berada di kelas service Dart murni (*pure Dart*) sehingga dapat diuji unit secara ketat tanpa UI/DB.
3. **Presisi Data**: Gramasi, kalori, makro (gram), hidrasi (ml), dan harga (IDR) disimpan sebagai `int` pada database dan domain model. Nilai tidak diketahui disimpan sebagai `null` (*nullable*), bukan `0`.
4. **Riwayat Imutabel**: Perubahan target atau profil menyimpan snapshot/versi baru pada tabel riwayat target tanpa menimpa log konsumsi atau workout masa lalu.
