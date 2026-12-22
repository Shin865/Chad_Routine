# Privasi & Keamanan Data (Privacy & Security)

1. **Local-First & Tanpa Cloud**: Seluruh profil, catatan makanan, latihan, hidrasi, tidur, target kustom, daftar notifikasi dalam aplikasi (`in_app_notifications`), dan progres tubuh disimpan lokal di SQLite perangkat (`chad_routine.sqlite`). Tidak ada server cloud atau akun login.
2. **Izin Minimal**:
   - `POST_NOTIFICATIONS` (opsional, diminta kontekstual pada Android 13+) untuk pengingat rutinitas lokal 5/10/15 menit sebelum jadwal. Jika ditolak, aplikasi tetap berjalan normal dan daftar pengingat cadangan tetap tersedia di dalam aplikasi.
   - `RECEIVE_BOOT_COMPLETED` untuk menjadwalkan ulang pengingat rutinitas lokal secara otomatis setelah perangkat dinyalakan ulang (`ScheduledNotificationBootReceiver`).
   - `INTERNET` hanya dipakai bila pengguna secara eksplisit mengaktifkan mode AI API eksternal.
   - **Alarm tepat (exact alarm)**: aplikasi tidak memaksa izin alarm tepat; bila sistem tidak mengizinkan alarm tepat, penjadwalan jatuh ke mode tidak-tepat (*inexact*) dan hal tersebut ditampilkan jujur di Pengaturan beserta petunjuk membuka pengaturan *Alarm & pengingat*.
3. **Kunci & PIN**: Kunci PIN aplikasi (hash SHA-256) dan API key AI opsional disimpan di `FlutterSecureStorage`, tidak pernah di source code atau log.
4. **Backup & Hapus Data**: Backup JSON disertai checksum SHA-256 dan divalidasi sebelum restore. Penghapusan semua data memerlukan konfirmasi ganda.
5. **Persetujuan Eksplisit**: Disclaimer kesehatan dan persetujuan pengiriman ringkasan AI / foto makanan dicatat versi dan waktunya di tabel `consent_records`.
6. **Foto Makanan & Progres Tubuh**: Foto disimpan secara lokal di direktori dokumen aplikasi (opsional, bisa tidak disimpan), tidak pernah diunggah ke server tanpa persetujuan eksplisit pengguna, dan otomatis dihapus saat entri diary/pengukuran terkait dihapus.
