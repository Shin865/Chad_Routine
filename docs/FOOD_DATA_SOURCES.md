# Sumber Data Pangan (Food Data Sources)

Dokumen ini mencatat hasil investigasi sumber data pangan untuk aplikasi **Personal Health & Muscle Coach** (Fase 0).

## 1. Ringkasan Audit Sumber Data

| Sumber | Status | Lisensi | Akses & Temuan Teknis | Strategi Aplikasi |
| :--- | :--- | :--- | :--- | :--- |
| **TKPI (Kemenkes RI / panganku.org)** | **BLOCKED** (bulk import otomatis) | Data Publik Pemerintah RI (Kemenkes RI) | `https://panganku.org/id-ID/beranda` merespons HTTP 200 sebagai portal web interaktif, namun **tidak menyediakan unduhan resmi CSV/JSON atau API publik**. | Tandai **BLOCKED** untuk impor massal otomatis. Sediakan fitur **Impor CSV oleh pengguna** agar pengguna dapat mengimpor data TKPI/lokal secara mandiri, ditambah **seed kecil makanan Indonesia** yang berlabel sumber & tingkat akurasi. |
| **USDA FoodData Central** | **PARTIAL** (API butuh key; bulk CC0 tersedia) | Public Domain (**CC0 1.0 Universal**) | `https://api.nal.usda.gov/fdc/v1/...` dengan `DEMO_KEY` mengembalikan HTTP 400 (memerlukan API key `api.data.gov` terdaftar). | Aplikasi offline-first tidak memanggil API saat runtime. Data referensi dapat diimpor melalui CSV/skrip offline dari bulk dataset CC0. |
| **Open Food Facts** | **PARTIAL** (rate-limit/503 saat uji) | **ODbL 1.0** (wajib atribusi kontributor Open Food Facts) | Uji akses `https://world.openfoodfacts.org/api/v2/search` mengembalikan HTTP 503 saat spike. | Tidak dijadikan ketergantungan inti offline. Jika digunakan di masa depan sebagai fitur opsional, wajib menyertakan atribusi ODbL 1.0. |

## 2. Kebijakan Data & Integritas Nilai Nutrisi

1. **Nilai tidak diketahui = `null` (unknown), BUKAN `0`.**
   - Jika suatu bahan pangan tidak memiliki data serat, natrium, vitamin, atau mineral tertentu, kolom disimpan sebagai `NULL` dan ditandai sebagai *unknown* pada agregasi harian serta UI.
2. **Label Sumber Data (`dataSource`)**:
   - `reference`: data referensi resmi / terverifikasi (mis. tabel komposisi terpublikasi).
   - `estimated`: estimasi porsi standar atau rentang makanan warung/restoran (mis. 1 porsi nasi padang/warteg dengan rentang min–maks).
   - `user-entered`: dimasukkan atau diimpor langsung oleh pengguna (termasuk impor CSV).
   - `actual`: pengukuran aktual dari label kemasan yang dicatat pengguna.
   - `AI-estimated`: estimasi dari asisten AI (jika fitur AI opsional diaktifkan; wajib koreksi pengguna).
3. **Satuan & Penyimpanan**:
   - Nilai nutrisi dasar disimpan **per 100 g** (gram/kkal/mg/mcg).
   - Gramasi porsi rumah tangga Indonesia (centong, potong, gelas, mangkuk, sendok) dan harga IDR disimpan sebagai **integer** (atau integer scaled/miligram bila diperlukan) untuk menghindari galat floating-point.

## 3. Format Impor CSV Pengguna

Pengguna dapat mengimpor data pangan lokal melalui menu Pengaturan / Database Pangan dengan kolom standar:
`name,alt_names,category,state,kcal_per_100g,protein_g_per_100g,carbs_g_per_100g,fat_g_per_100g,fiber_g_per_100g,sodium_mg_per_100g,serving_name,serving_grams,source_label,notes`

- Kolom kosong untuk mikronutrien/serat akan disimpan sebagai `NULL` (`unknown`), bukan `0`.
