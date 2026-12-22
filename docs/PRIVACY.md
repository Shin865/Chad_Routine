# Privasi & Keamanan Data (Privacy & Security)

1. **Local-First & Tanpa Cloud**: Seluruh profil, catatan makanan, latihan, hidrasi, tidur, dan progres tubuh disimpan lokal di SQLite perangkat (`chad_routine.sqlite`). Tidak ada server cloud atau akun login.
2. **Izin Minimal**: Hanya `POST_NOTIFICATIONS` (opsional, untuk pengingat lokal Android 13+) dan `INTERNET` (hanya dipakai bila pengguna secara eksplisit mengaktifkan mode AI API eksternal).
3. **Kunci & PIN**: Kunci PIN aplikasi (hash SHA-256) dan API key AI opsional disimpan di `FlutterSecureStorage`, tidak pernah di source code atau log.
4. **Backup & Hapus Data**: Backup JSON disertai checksum SHA-256 dan divalidasi sebelum restore. Penghapusan semua data memerlukan konfirmasi ganda.
5. **Persetujuan Eksplisit**: Disclaimer kesehatan dan persetujuan pengiriman ringkasan AI / foto makanan dicatat versi dan waktunya di tabel `consent_records`.
6. **Foto Makanan & Progres Tubuh**: Foto disimpan secara lokal di direktori dokumen aplikasi (opsional, bisa tidak disimpan), tidak pernah diunggah ke server tanpa persetujuan eksplisit pengguna, dan otomatis dihapus saat entri diary/pengukuran terkait dihapus.
