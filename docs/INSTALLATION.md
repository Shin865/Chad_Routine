# Panduan Instalasi & Skrip Windows (Installation)

## 1. Prasyarat Lingkungan
- Flutter SDK `3.24.5` (`D:\flutter\bin`)
- Java JDK `17` (`D:\jdk-17\jdk-17.0.20.1+1`)
- Android SDK (`C:\Users\ACER\AppData\Local\Android\Sdk`)

## 2. Menjalankan Tes & Pemeriksaan
```powershell
.\scripts\health_check.ps1
```

## 3. Membangun APK
```powershell
.\scripts\build_apk.ps1 -Mode debug
```
Untuk `release` APK, siapkan `android/key.properties` di luar repositori (lihat `docs/APK_RELEASE.md`).

## 4. Instalasi ke Perangkat Android
```powershell
adb install -r build\app\outputs\flutter-apk\app-debug.apk
```
> Untuk pembaruan versi berikutnya, gunakan `adb install -r` dengan `applicationId` dan signing key yang sama agar data lokal tidak hilang.
