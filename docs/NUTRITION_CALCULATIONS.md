# Perhitungan Nutrisi & Kebugaran (Nutrition Calculations)

Versi Formula: **`v1.0.0`**

Semua perhitungan inti bersifat **deterministik** di layanan kalkulasi terpisah (`NutritionCalculatorService`). AI tidak pernah menghitung atau mengubah angka.

## 1. Indeks Massa Tubuh (BMI)
Hanya dihitung bila berat badan (`W`, kg) dan tinggi badan (`H`, cm) diisi:
$$\text{BMI} = \frac{W}{(H / 100)^2}$$
- Kategori skrining WHO Asia-Pasifik / umum dicatat sebagai referensi skrining, bukan diagnosis:
  - `< 18,5`: Berat badan kurang (memicu pengaman anti-defisit)
  - `18,5 – 24,9`: Rentang normal umum
  - `25,0 – 29,9`: Kelebihan berat badan
  - `≥ 30,0`: Obesitas
- Referensi: World Health Organization (WHO).

## 2. Basal Metabolic Rate (BMR) — Mifflin-St Jeor (1990)
- **Laki-laki**:
  $$\text{BMR} = 10 \times W + 6.25 \times H - 5 \times A + 5$$
- **Perempuan**:
  $$\text{BMR} = 10 \times W + 6.25 \times H - 5 \times A - 161$$
  di mana $W$ = berat badan (kg), $H$ = tinggi badan (cm), $A$ = usia (tahun).
- Sumber: Mifflin MD, St Jeor ST, et al. *Am J Clin Nutr*. 1990;51(2):241–247.

## 3. Total Daily Energy Expenditure (TDEE)
$$\text{TDEE} = \text{round}(\text{BMR} \times F_{\text{aktivitas}})$$
Faktor aktivitas terkonfigurasi (dijelaskan sebagai estimasi):
- `sedentary` (Minim gerak / kerja meja): `1.20`
- `light` (Aktivitas ringan / olahraga 1–2x/minggu): `1.375`
- `moderate` (Aktivitas sedang / olahraga 3–5x/minggu): `1.55`
- `active` (Aktif / olahraga 6–7x/minggu atau kerja fisik): `1.725`

## 4. Target Kalori Harian per Tujuan / Kondisi Tubuh
- **Muscle Gain** (*"Ingin menambah berat badan/massa otot"*):
  - Surplus konservatif: **`+250 kkal/hari`** (rentang aman pemula +200 s.d. +300 kkal/hari untuk meminimalkan penambahan lemak berlebih).
- **Maintenance / Recomposition** (*"Merasa sudah sesuai"*):
  - **`TDEE + 0 kkal/hari`** (fokus latihan kekuatan & protein cukup).
- **Fat Loss Konservatif** (*"Ingin mengurangi lemak tubuh"*):
  - Defisit konservatif: **`-350 kkal/hari`** (laju turun berat teoretis ~0,3–0,4 kg/minggu; tanpa defisit agresif).
  - **Clamping aman**: tidak boleh kurang dari **1.500 kkal** (laki-laki) atau **1.200 kkal** (perempuan). Jika TDEE sudah di bawah batas tersebut, target dijepit ke batas minimum atau defisit dinonaktifkan bila BMI < 18,5.

## 5. Target Makronutrien (Disimpan sebagai Integer Gram)
Konversi energi: Protein = 4 kkal/g, Karbohidrat = 4 kkal/g, Lemak = 9 kkal/g.
1. **Protein** (terkonfigurasi per kg berat badan sesuai tujuan, acuan latihan kekuatan ISSN 1,4–2,0 g/kg):
   - Muscle Gain: **`1.8 g/kg`**
   - Maintenance / Recomposition: **`1.6 g/kg`**
   - Fat Loss Konservatif (menjaga massa otot): **`1.8 g/kg`**
2. **Lemak**:
   - **`25%`** dari target kalori harian ($\text{round}((\text{TargetKalori} \times 0.25) / 9)$), dengan lantai minimum **0.6 g/kg** agar fungsi hormonal tetap terjaga (selama tidak melebihi total kalori).
3. **Karbohidrat**:
   - Dari **sisa energi**:
     $$\text{Karbo (g)} = \text{max}\left(0, \text{round}\left(\frac{\text{TargetKalori} - (\text{Protein} \times 4 + \text{Lemak} \times 9)}{4}\right)\right)$$
4. **Serat**:
   - **`14 g per 1.000 kkal`** target harian (acuan IOM / Dietary Guidelines), dibulatkan ke integer terdekat.

## 6. Target Hidrasi Harian (Disimpan sebagai Integer ml)
Terkonfigurasi berdasarkan berat badan dan tingkat aktivitas (bukan satu angka statis untuk semua):
- Jika berat badan tersedia: **`35 ml × W`** + tambahan aktivitas (`+0 ml` sedentary, `+250 ml` light, `+400 ml` moderate, `+600 ml` active).
- Jika berat badan tidak diisi (mode tanpa angka kalori): acuan dasar dewasa **`2.000 ml`** (sedentary/light) atau **`2.300 ml`** (moderate/active), dijelaskan sebagai estimasi umum.
