# Rencana Pengujian (Test Plan)

1. **Golden Dataset (`test/golden_nutrition_test.dart`)**: Validasi BMR Mifflin-St Jeor, TDEE, makro, batas aman 1.200/1.500 kkal, mode tanpa angka kalori, pengaman BMI <18,5, ketidakselarasan BMI vs pilihan, serta gerbang usia <18 / kondisi medis.
2. **Pangan & Rekomendasi (`test/food_and_recommendation_test.dart`)**: Seed pangan Indonesia, nilai `unknown` (`NULL`) != `0`, impor CSV, CRUD diary tanpa hitung ganda, resep per porsi, perubahan target tidak mengubah riwayat, filter alergi/anggaran, kasus kalori kecil vs protein besar, dan kasus tanpa kandidat valid.
3. **Latihan, Rutinitas, AI & Backup (`test/workout_and_wellness_test.dart`)**: Cakupan 10 kelompok otot, filter nyeri, sesi 20 menit, aturan progressive overload, pemulihan sesi `in_progress`, reschedule tanpa duplikasi, durasi tidur lintas tengah malam, red-team guardrail AI, dan validasi checksum backup/restore.
4. **Widget Test (`test/widget_test.dart`)**: Tampilan pilihan kondisi tubuh netral dan input berat/tinggi opsional pada onboarding.
