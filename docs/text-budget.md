# Anggaran Teks (Text Budget — Sebelum vs Sesudah)

Pengukuran kata statis literal `Text('...')` pada seluruh berkas layar (termasuk seluruh dialog, bottom sheet, dan tab di dalam file).

| Layar / File | Kata Statis (Sebelum) | Kata Statis (Sesudah) | Visual Pengganti Teks |
| :--- | :---: | :---: | :--- |
| `home_dashboard_screen.dart` (Home + sheets) | **101** | **96** | `AppRing` 3-bagian + `AppProgressBar` + `AppIcons` 2×3 + *Garis hari* |
| `nutrition_screen.dart` (Nutrisi + dialogs) | **155** | **122** | `MacroStackedBar` + `BalancedPlateDiagram` (mode porsi) |
| `workout_screen.dart` (Latihan + 4 tab) | **69** | **69** | `MuscleMapFilter` siluet `CustomPainter` interaktif + 22 gambar CC0 |
| `progress_screen.dart` (Progres + 5 tab) | **98** | **93** | `HydrationGlassesRow` (8 gelas + `+150/+250/+500 ml`) + `SleepTimelineBar` (5 titik kualitas) |
| `meal_planner_screen.dart` | **21** | **21** | Daftar rencana 2 baris |
| `photo_calorie_screen.dart` | **106** | **106** | Tidak diubah (teks persetujuan & peringatan akurasi wajib) |
| `sport_options_screen.dart` | **35** | **35** | Bar progres WHO mingguan |
| `media_attribution_screen.dart` | **20** | **20** | Lisensi wajib dipertahankan |
| `onboarding_screen.dart` | **134** | **134** | Tidak diubah pada putaran ini |
| `profile_screen.dart` | **127** | **127** | Tidak diubah pada putaran ini |
| `why_this_number_screen.dart` | **50** | **50** | Penjelasan rumus lengkap |
| `ai_assistant_screen.dart` | **49** | **49** | Peringatan AI & persetujuan wajib |
| `settings_screen.dart` | **105** | **105** | Tidak diubah pada putaran ini |
| `skip_reason_sheet.dart` | **33** | **33** | Chip alasan wajib |

## Catatan Kejujuran
- Angka di atas menghitung **seluruh** literal `Text` di dalam file (termasuk dialog, form, dan sheet pengungkapan bertahap). Penurunan ≥40% secara penuh di seluruh dialog/form belum tercapai pada putaran ini; fokus utama putaran ini adalah mengganti teks naratif terpanjang di layar utama **Home, Nutrisi, Latihan, Progres** dengan komponen visual fungsional (`AppRing`, `AppProgressBar`, `MacroStackedBar`, `BalancedPlateDiagram`, `HydrationGlassesRow`, `SleepTimelineBar`, `WeeklyConsistencyBars`, `MuscleMapFilter`) dan set ikon tunggal `AppIcons`.
- `assets/exercises/`: **11 gerakan bergambar CC0 (22 file PNG)**, **29 gerakan teks saja (`PARTIAL`)**.
