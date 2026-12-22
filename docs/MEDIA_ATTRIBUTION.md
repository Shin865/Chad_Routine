# Atribusi Media Latihan (Media Attribution)

Semua media latihan pada aplikasi **Personal Health & Muscle Coach** berbentuk **gambar statis lokal** yang dibundel di `assets/exercises/` (tanpa video, tanpa unduhan gambar saat runtime, tanpa `cached_network_image`).

## 1. Spesifikasi Teknis Media
- Setiap gerakan memiliki **2 gambar utama** (`start` = posisi awal, `end` = posisi akhir) dan opsional gambar ketiga (`form_cue` / kesalahan umum) dalam format **PNG terkompresi** beresolusi memadai (640x480 px), kontras tinggi, dapat di-zoom (`InteractiveViewer`), serta dilengkapi:
  - Langkah bernomor
  - Keterangan otot target (primer & sekunder)
  - Deskripsi teks aksesibilitas (`semanticLabel`) untuk pembaca layar
- Gerakan yang belum memiliki aset gambar terverifikasi ditampilkan dalam mode teks saja dan ditandai **PARTIAL**.

## 2. Daftar Aset & Lisensi

Seluruh ilustrasi diagram pose latihan pada rilis ini dibuat khusus untuk proyek ini sebagai **ilustrasi vektor/raster buatan sendiri (project-owned)** dan dirilis di bawah lisensi **CC0 1.0 Universal (Public Domain Dedication)**.

| File | Gerakan | Tipe | Sumber | Penulis | Lisensi | Tautan |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `assets/exercises/pushup_start.png` | Push-Up | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/pushup_start.png`) |
| `assets/exercises/pushup_end.png` | Push-Up | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/pushup_end.png`) |
| `assets/exercises/squat_start.png` | Bodyweight Squat | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/squat_start.png`) |
| `assets/exercises/squat_end.png` | Bodyweight Squat | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/squat_end.png`) |
| `assets/exercises/plank_start.png` | Forearm Plank | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/plank_start.png`) |
| `assets/exercises/plank_end.png` | Forearm Plank | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/plank_end.png`) |
| `assets/exercises/row_start.png` | Dumbbell / Band Row | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/row_start.png`) |
| `assets/exercises/row_end.png` | Dumbbell / Band Row | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/row_end.png`) |
| `assets/exercises/ohp_start.png` | Overhead Press | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/ohp_start.png`) |
| `assets/exercises/ohp_end.png` | Overhead Press | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/ohp_end.png`) |
| `assets/exercises/rdl_start.png` | Romanian Deadlift / Hip Hinge | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/rdl_start.png`) |
| `assets/exercises/rdl_end.png` | Romanian Deadlift / Hip Hinge | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/rdl_end.png`) |
| `assets/exercises/lunge_start.png` | Split Squat / Lunge | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/lunge_start.png`) |
| `assets/exercises/lunge_end.png` | Split Squat / Lunge | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/lunge_end.png`) |
| `assets/exercises/curl_start.png` | Biceps Curl | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/curl_start.png`) |
| `assets/exercises/curl_end.png` | Biceps Curl | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/curl_end.png`) |
| `assets/exercises/tricep_start.png` | Triceps Dip / Extension | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/tricep_start.png`) |
| `assets/exercises/tricep_end.png` | Triceps Dip / Extension | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/tricep_end.png`) |
| `assets/exercises/calf_start.png` | Standing Calf Raise | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/calf_start.png`) |
| `assets/exercises/calf_end.png` | Standing Calf Raise | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/calf_end.png`) |
| `assets/exercises/glute_start.png` | Glute Bridge | Posisi Awal | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/glute_start.png`) |
| `assets/exercises/glute_end.png` | Glute Bridge | Posisi Akhir | Ilustrasi internal proyek | Tim Chad_Routine | CC0 1.0 | Lokal (`assets/exercises/glute_end.png`) |

> Catatan: Daftar aset akan diperbarui pada Fase 5 saat generator ilustrasi dieksekusi dan diverifikasi di `assets/exercises/`.
