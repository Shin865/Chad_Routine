# Skema Database & ERD Minimal MVP (Database Schema)

Database menggunakan **SQLite + Drift** dengan `schemaVersion` eksplisit dan dukungan migrasi bertahap.

## 1. ERD Minimal Rilis 1 (MVP)

```mermaid
erDiagram
    USER_PROFILES ||--o{ NUTRITION_TARGETS : "memiliki riwayat"
    FOOD_ITEMS ||--o{ FOOD_PORTIONS : "memiliki porsi"
    FOOD_ITEMS ||--o{ FOOD_DIARY_ENTRIES : "dicatat pada"
    FOOD_RECIPES ||--o{ FOOD_RECIPE_INGREDIENTS : "terdiri dari"
    FOOD_ITEMS ||--o{ FOOD_RECIPE_INGREDIENTS : "digunakan di"

    USER_PROFILES {
        int id PK
        int age
        string biological_sex
        string activity_level
        string body_condition_choice
        string goal_type
        int weight_kg_x10 "nullable (opsional)"
        int height_cm_x10 "nullable (opsional)"
        bool calorie_hidden_mode
        string allergies_json
        string medical_flags_json
        bool safety_restricted
        datetime updated_at
    }

    NUTRITION_TARGETS {
        int id PK
        int profile_id FK
        int target_kcal "nullable jika tanpa berat/tinggi"
        int protein_g "nullable"
        int carbs_g "nullable"
        int fat_g "nullable"
        int fiber_g "nullable"
        int hydration_ml
        int bmr_kcal "nullable"
        int tdee_kcal "nullable"
        string formula_version
        string source_note
        bool is_portion_only_mode
        datetime created_at
    }

    FOOD_ITEMS {
        int id PK
        string name
        string alt_names
        string category
        string state "raw|cooked|ready"
        int kcal_per_100g "nullable"
        int protein_g_x10_per_100g "nullable"
        int carbs_g_x10_per_100g "nullable"
        int fat_g_x10_per_100g "nullable"
        int fiber_g_x10_per_100g "nullable"
        int sodium_mg_per_100g "nullable"
        string data_source "reference|estimated|user_entered|actual|ai_estimated"
        string source_detail
        int completeness_score
        int estimated_price_idr_per_100g "nullable"
        bool is_favorite
        datetime created_at
    }

    FOOD_PORTIONS {
        int id PK
        int food_id FK
        string label "centong|potong|gelas|mangkuk|sendok|porsi"
        int grams
        int min_grams "nullable (untuk rentang warung)"
        int max_grams "nullable (untuk rentang warung)"
        bool is_estimated
    }

    FOOD_DIARY_ENTRIES {
        int id PK
        string date_key "YYYY-MM-DD"
        string meal_slot "sarapan|snack_pagi|makan_siang|snack_sore|makan_malam|snack_malam"
        int food_id FK "nullable jika resep/custom"
        int recipe_id FK "nullable"
        string food_name_snapshot
        int grams
        int kcal "nullable"
        int protein_g_x10 "nullable"
        int carbs_g_x10 "nullable"
        int fat_g_x10 "nullable"
        int fiber_g_x10 "nullable"
        bool has_unknown_nutrients
        string data_source
        datetime logged_at
    }
```

## 2. Catatan Skema
- `weight_kg_x10` dan nilai makro `*_g_x10` disimpan sebagai integer (mis. `18.5 g` -> `185`) agar presisi desimal 1 angka tetap terjaga tanpa floating-point.
- Tabel untuk Fase 5–10 (`exercises`, `workout_sessions`, `workout_sets`, `daily_routines`, `hydration_logs`, `sleep_logs`, `body_measurements`, `recommendation_logs`, `meal_plans`) akan ditambahkan melalui migrasi `schemaVersion` saat masing-masing fase dibangun.
