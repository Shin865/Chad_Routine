# Laporan Pembersihan Repository (Cleanup Report)

Branch kerja: `cleanup/standalone-mobile`  
Tujuan: Merapikan repository **ChadRoutine** menjadi aplikasi **Android standalone** tanpa mengubah perilaku, tampilan, data pengguna, identitas aplikasi, maupun tanda tangan APK.

---

## 1. Tabel Penghapusan

| Item (file/folder/paket/izin) | Kategori | Alasan | Bukti | Commit | Cara mengembalikan |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `web/index.html`, `web/manifest.json`, `web/sqlite3.wasm` | Platform non-mobile | Proyek menjadi Android-only; tidak ada target web di CI/release. Dapat dibuat ulang via `flutter create --platforms=web`. | Tidak ada referensi aktif di `ci.yml` atau `release.yml`. | `c9d1e54` | `git revert c9d1e54` |
| `lib/core/database/db_connection_web.dart` | Kode platform web | Stub koneksi SQLite WASM in-memory untuk preview web; tidak dipakai pada build Android. | Hanya diekspor kondisional oleh `db_connection.dart`. | `c9d1e54` | `git revert c9d1e54` |
| `lib/features/settings_backup/data/file_saver_web.dart` | Kode platform web | Stub penyimpanan file web; tidak dipakai pada build Android. | Hanya diekspor kondisional oleh `file_saver.dart`. | `c9d1e54` | `git revert c9d1e54` |
| `cupertino_icons` (`pubspec.yaml` + `pubspec.lock`) | Dependensi tak terpakai | Tidak ada impor `package:cupertino_icons/` di `lib/` maupun `test/`. | Grep impor = `0`, `flutter analyze` bersih, `flutter build apk --release` lulus. | `e3e8853` | `git revert e3e8853` |
| Entri `**/ios/Flutter/.last_build_id` di `.gitignore` | Konfigurasi platform iOS | Proyek tidak memiliki folder `ios/`. | Pohon folder top-level tidak memuat `ios/`. | `ed33b75` | `git revert ed33b75` |

---

## 2. Dipertahankan Dengan Sengaja

| Item | Alasan Dipertahankan |
| :--- | :--- |
| `applicationId = com.chadroutine.healthcoach`, `namespace = com.chadroutine.chad_routine`, `version = 1.0.0-beta.1+1` | Identitas aplikasi dan kompatibilitas pembaruan di atas versi lama. |
| `signingConfigs.release` & pengaman `android/key.properties` | Menjamin APK release hanya ditandatangani dengan keystore rilis asli (`de6065a7...`). |
| `lib/core/database/app_database.dart` (`schemaVersion = 4`) & seluruh migrasi v1→v2→v3→v4 | Menjaga integritas data pengguna lama saat upgrade. |
| `lib/core/database/app_database.g.dart` | Berkas generated Drift yang di-commit; CI tidak menjalankan `build_runner`. |
| `assets/exercises/*.png` (22 file) & `assets/fonts/Geist-*.ttf` (4 file) | Semua 22 gambar latihan terpakai di kode/seed; 4 font Geist terdaftar di `pubspec.yaml`. |
| `dio` & izin `INTERNET` | Masih dipakai untuk fitur **opsional** berpersetujuan pengguna: `ai_assistant_service.dart` (AI API eksternal) dan `photo_calorie_estimator_service.dart` (estimasi foto OpenAI-compatible). |
| `sqlite3_flutter_libs` | Dependensi runtime native Android untuk `drift` (tidak memiliki impor Dart langsung). |
| Izin `POST_NOTIFICATIONS` & `RECEIVE_BOOT_COMPLETED` | Dipakai oleh pengingat rutinitas lokal 5/10/15 menit dan `ScheduledNotificationBootReceiver`. |
| `.github/workflows/ci.yml` & `.github/workflows/release.yml` | Workflow build, test, dan release APK bertanda tangan yang aktif. |
| `scripts/generate_exercise_media.py`, `scripts/generate_launcher_icons.py`, `scripts/build_apk.ps1`, `scripts/health_check.ps1` | Skrip utilitas pengembang yang masih relevan untuk build dan pembuatan aset. |

---

## 3. Perbandingan Sebelum vs Sesudah

| Metrik | Baseline (`4da640e`) | Sesudah (`ed33b75`) | Keterangan |
| :--- | :--- | :--- | :--- |
| Ukuran APK release | `34.190.223` byte (`32,61 MB`) | `34.189.218` byte (`32,61 MB`) | Turun `1.005` byte |
| File Dart di `lib/` | `47` file | `45` file | `-2` stub web |
| Total baris di `lib/` | `32.018` baris | `32.000` baris | `-18` baris |
| Dependensi langsung (`pubspec.yaml`) | `18` paket | `17` paket | `-1` (`cupertino_icons`) |
| Izin Android (`AndroidManifest.xml`) | `3` izin (`POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`, `INTERNET`) | `3` izin | Semua masih dipakai |
| Warning/Info `flutter analyze` | `0` issues | `0` issues | Bersih |
| Jumlah tes (`flutter test`) | `35` lulus | `35` lulus | Tidak ada tes berkurang |
| Aset di `assets/` | `26` file (22 PNG + 4 TTF) | `26` file | Tidak ada aset yatim |

---

## 4. Verifikasi

| Pemeriksaan | Status | Bukti |
| :--- | :--- | :--- |
| `dart format --output=none --set-exit-if-changed lib test` | **LULUS** | `Formatted 54 files (0 changed)` |
| `flutter analyze` | **LULUS** | `No issues found!` |
| `dart fix --dry-run` | **LULUS** | `Nothing to fix!` |
| `flutter test` | **LULUS** | `00:05 +35: All tests passed!` |
| `flutter build apk --release` | **LULUS** | `build\app\outputs\flutter-apk\app-release.apk` (`34.189.218` byte, SHA-256 `BBDEA4D83B035C6232BBD984DC928E5913D4246A2653E1255E53B56F7B54D31A`) |
| Identitas aplikasi & sertifikat (`apksigner verify --print-certs`) | **LULUS** | `applicationId`: `com.chadroutine.healthcoach`, `namespace`: `com.chadroutine.chad_routine`, `version`: `1.0.0-beta.1+1`, Cert SHA-256: `de6065a76e2dc5edc92a08f19e29f6a5a7dc7eeaeb0a48f9caae862da97e857e` (identik baseline) |
| Migrasi DB v1→v2→v3→v4 | **LULUS** | Tercakup dan lulus di `gym_and_sport_test.dart`, `routine_and_ui_test.dart`, `portion_target_notif_test.dart` |
| Backup/restore & flow inti | **LULUS** | Tercakup dan lulus di `workout_and_wellness_test.dart`, `food_and_recommendation_test.dart`, `portion_target_notif_test.dart` |
| File rahasia/kunci di Git (`git ls-files`) | **LULUS** | Tidak ada `key.properties`, `*.jks`, `*.keystore`, `.env`, atau DB SQLite yang ter-commit |
| Uji mode pesawat & update di atas versi lama di perangkat nyata | **BELUM TERVERIFIKASI** | Tidak ada perangkat Android/emulator terhubung (`adb devices` kosong) |
| Eksekusi remote GitHub Actions CI | **BELUM TERVERIFIKASI** | Branch `cleanup/standalone-mobile` belum di-push ke `origin` |

---

## 5. Temuan & Catatan untuk Pemilik Repo

1. **Dependensi `dio` + Izin `INTERNET`**: Dipertahankan karena dipakai oleh fitur opsional AI Assistant & estimasi kalori foto online (berpersetujuan eksplisit). Jika ke depan pemilik ingin 100% tanpa kode HTTP, dua file tersebut dapat disederhanakan menjadi local-only.
2. **Peringatan Tree-Shaker `CupertinoIcons`**: Saat `flutter build apk --release`, muncul pesan informatif Flutter terkait referensi font `packages/cupertino_icons/CupertinoIcons` (tetap lulus build & hanya `MaterialIcons` yang di-bundle).
3. **Opsi `minifyEnabled`/`shrinkResources`**: Tidak diaktifkan pada refactor ini agar menghindari risiko regresi Refleksi/Drift/notifikasi tanpa pengujian perangkat fisik nyata.
4. **Kunci/Rahasia**: Tidak ada kunci signing atau file `.env` yang ter-commit di repository.
5. **Riwayat Commit Branch `cleanup/standalone-mobile`**:
   - `4da640e` — `chore: snapshot state sebelum cleanup standalone mobile`
   - `c9d1e54` — `hapus platform web dan stub koneksi web`
   - `e3e8853` — `hapus dependensi tak terpakai cupertino_icons`
   - `ed33b75` — `rapikan .gitignore dan perbarui dokumentasi arsitektur standalone`
