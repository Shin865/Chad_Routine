# Rilis APK Android (APK Release)

- **Application ID**: `com.chadroutine.healthcoach`
- **Versi**: `1.0.0+1` (`versionName = 1.0.0`, `versionCode = 1`)
- **Izin**: `POST_NOTIFICATIONS` (opsional), `INTERNET` (hanya untuk AI API opsional). `android:allowBackup="false"`.

## 1. Membuat Signing Keystore (Sekali Saja)
Jalankan di luar repositori (jangan simpan keystore di dalam folder proyek atau commit ke GitHub):
```powershell
keytool -genkey -v -keystore C:\secure\upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
> **PENTING**: Simpan file `upload-keystore.jks` dan passwordnya di tempat aman. Anda wajib memakai keystore yang sama untuk semua update versi berikutnya agar pengguna bisa update tanpa uninstall.

## 2. Rilis Otomatis melalui GitHub Actions (Direkomendasikan)
Workflow [`.github/workflows/release.yml`](../.github/workflows/release.yml) akan otomatis mem-build APK release bertanda tangan, membuat file checksum `.sha256`, dan menerbitkannya ke halaman **GitHub Releases**.

### Langkah Setup GitHub Secrets
1. Konversi file keystore ke Base64:
   ```powershell
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("C:\secure\upload-keystore.jks")) | Set-Clipboard
   ```
2. Buka repository di GitHub → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**.
3. Tambahkan 4 secret berikut:
   - `KEYSTORE_BASE64`: hasil string Base64 dari langkah 1.
   - `KEYSTORE_PASSWORD`: password keystore.
   - `KEY_ALIAS`: alias key (contoh: `upload`).
   - `KEY_PASSWORD`: password key.

### Menerbitkan Rilis Baru
1. Naikkan versi di `pubspec.yaml` (contoh: `version: 1.0.1+2`).
2. Commit & push ke `main`, lalu buat dan push tag:
   ```powershell
   git tag v1.0.1
   git push origin v1.0.1
   ```
3. Tunggu workflow **Release Android APK** selesai di tab **Actions**.
4. Pengguna dapat mengunduh file `PersonalHealthMuscleCoach-v1.0.1.apk` langsung di tab **Releases**.

## 3. Build Release Lokal (Alternatif)
`android/app/build.gradle` membaca `android/key.properties` (sudah masuk `.gitignore`) dan **menggagalkan build release** secara eksplisit apabila file tersebut tidak ditemukan (tidak diam-diam memakai debug key).

Contoh isi `android/key.properties` (lokal saja, jangan commit):
```properties
storePassword=PASSWORD_KEYSTORE
keyPassword=PASSWORD_KEY
keyAlias=upload
storeFile=C:/secure/upload-keystore.jks
```
Lalu jalankan:
```powershell
.\scripts\build_apk.ps1 -Mode release
```
