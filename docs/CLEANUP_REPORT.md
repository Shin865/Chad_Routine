# Laporan Pembersihan Repository & Audit GitHub Hygiene

Branch kerja: `chore/cleanup-and-gitignore`  
Tujuan: Memastikan repository **ChadRoutine** bersih, standalone Android, bebas file rahasia/build yang dilacak Git, dan lulus build/tes dari **clone bersih**.

---

## 1. GitHub Hygiene & `.gitignore`

| File / Pola | Kategori | Tadinya dilacak? | Tindakan | Commit |
| :--- | :--- | :---: | :--- | :--- |
| `*.orig`, `*.rej`, `*.bak`, `*~`, `*.tmp`, `hs_err_pid*` | Sisa editor/crash | Tidak | Ditambahkan ke `.gitignore` | `0f3bf1e` |
| `.flutter-versions`, `.packages`, `test/.test_coverage.dart`, `**/GeneratedPluginRegistrant.{java,m,h}` | Artefak Flutter | Tidak | Ditambahkan ke `.gitignore` | `0f3bf1e` |
| `/android/app/build/`, `*.apk`, `*.aab`, `*.ap_`, `*.dex` | Artefak build Android | Tidak | Ditambahkan ke `.gitignore` | `0f3bf1e` |
| `**/*.pfx`, `**/id_rsa*`, `serviceAccount*.json`, `secrets*.json`, `google-services.json` | Rahasia | Tidak | Ditambahkan ke `.gitignore` | `0f3bf1e` |
| `node_modules/`, `.cache/` | Alat lokal | Tidak | Ditambahkan ke `.gitignore` | `0f3bf1e` |
| `**/ios/Flutter/.last_build_id` | Platform iOS lama | Tidak | Sudah dihapus pada cleanup sebelumnya | `ed33b75` |

### Sengaja TIDAK Di-ignore (Wajib Tetap Dilacak)
`pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`, `lib/`, `test/`, `assets/fonts/`, `assets/exercises/`, `lib/core/database/app_database.g.dart`, `android/app/build.gradle`, `android/settings.gradle`, `android/gradle.properties`, `android/gradle/wrapper/gradle-wrapper.properties`, `android/app/src/main/AndroidManifest.xml`, `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png`, `.github/workflows/ci.yml`, `.github/workflows/release.yml`, `README.md`, `docs/MEDIA_ATTRIBUTION.md`.  
Terverifikasi dengan `git check-ignore -v`: **0** file penting ter-ignore.

---

## 2. Pemindaian Rahasia & Riwayat Git

- **Working tree (`git ls-files`)**: **`0`** kecocokan pola rahasia (`AKIA`, `AIza`, `sk-`, `ghp_`, `xox`, `BEGIN PRIVATE KEY`).
- **Riwayat Git (`git log --all --diff-filter=A --name-only`)**: **`0`** file sensitif (`key.properties`, `*.jks`, `*.keystore`, `.env`, `*.apk`, `*.aab`, `*.pem`, `*.p12`, `*.pfx`, `id_rsa`, `serviceAccount`).
- **Tracked-but-ignored (`git ls-files -ci --exclude-standard`)**: **kosong (0 file)**.
- **Rekomendasi rotasi**: Tidak diperlukan (tidak ada rahasia yang pernah masuk Git).

---

## 3. Dipertahankan Dengan Sengaja

| Item | Alasan |
| :--- | :--- |
| `applicationId = com.chadroutine.healthcoach`, `namespace = com.chadroutine.chad_routine`, `version = 1.0.0-beta.3+3` | Identitas aplikasi & jalur update pengguna lama. |
| `signingConfigs.release` & pengaman `android/key.properties` | Build release wajib memakai keystore asli (`de6065a7...`). |
| `app_database.dart` (`schemaVersion = 4`) & seluruh migrasi v1→v4 + `app_database.g.dart` | Integritas data pengguna lama & CI tidak menjalankan `build_runner`. |
| `sqlite3_flutter_libs` | Dependensi runtime native Android untuk `drift` (0 impor Dart langsung). |
| `assets/exercises/*.png` (22 PNG CC0) & `assets/fonts/Geist-*.ttf` (4 TTF) | Seluruhnya terpakai. |
| `POST_NOTIFICATIONS` & `RECEIVE_BOOT_COMPLETED` | Pengingat rutinitas/air lokal offline & penjadwalan ulang pasca-reboot. |

---

## 4. Metrik & Identitas

- **Tracked files**: `131` file
- **Ukuran `.git`**: `1.74 MB` (`1.828.315` byte)
- **Berkas yatim di `lib/`**: `0`
- **Dependensi langsung tak terpakai**: `0`
- **Izin Android**: `2` (`POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`) — **tanpa `INTERNET` & tanpa `CAMERA`**
- **Ukuran APK release**: `31.83 MB` (`33.380.417` byte)
- **Sertifikat penanda tangan APK (`apksigner`)**: `SHA-256: de6065a76e2dc5edc92a08f19e29f6a5a7dc7eeaeb0a48f9caae862da97e857e` (identik baseline)

---

## 5. Verifikasi Akhir

| Pemeriksaan | Status | Bukti |
| :--- | :--- | :--- |
| `git ls-files -ci --exclude-standard` | **LULUS** | Kosong (0 file) |
| Pemindaian rahasia & histori Git | **LULUS** | 0 temuan |
| `git check-ignore -v` pada 18 file penting | **LULUS** | 0 file penting ter-ignore |
| `flutter analyze` | **LULUS** | `No issues found!` |
| `flutter test` | **LULUS** | **`34/34` lulus** |
| **Clone bersih** (`git clone` → `pub get` → `analyze` → `test` → `build apk --debug`) | **LULUS** | `CLEAN_CLONE_ALL_PASSED` (84.1s debug APK) |
| Identitas & sertifikat `apksigner` | **LULUS** | `de6065a7...` identik baseline |
| Uji instalasi di atas versi lama pada perangkat fisik | **BELUM TERVERIFIKASI** | Tidak ada perangkat Android/emulator terhubung |
| Eksekusi CI remote branch `chore/cleanup-and-gitignore` | **BELUM TERVERIFIKASI** | Branch belum di-push ke `origin` |
