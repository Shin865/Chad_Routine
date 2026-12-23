import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_visuals.dart';
import '../../../core/widgets/state_views.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../data/food_repository.dart';
import '../domain/food_recommendation_service.dart';

class NutritionScreen extends ConsumerStatefulWidget {
  const NutritionScreen({super.key});

  @override
  ConsumerState<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends ConsumerState<NutritionScreen> {
  DateTime _selectedDate = DateTime.now();
  bool _noCookOnly = false;
  int? _maxBudgetIdr;

  static const _mealSlots = <(String key, String label)>[
    ('sarapan', 'Sarapan'),
    ('snack_pagi', 'Snack Pagi'),
    ('makan_siang', 'Makan Siang'),
    ('snack_sore', 'Snack Sore'),
    ('makan_malam', 'Makan Malam'),
    ('snack_malam', 'Snack Malam'),
  ];

  @override
  Widget build(BuildContext context) {
    final dateKey = IdFormatters.dateKey(_selectedDate);
    final profile = ref.watch(activeProfileProvider).valueOrNull;
    final target = ref.watch(latestTargetProvider).valueOrNull;
    final entriesAsync = ref.watch(dailyDiaryEntriesProvider(dateKey));
    final summaryAsync = ref.watch(dailyNutritionSummaryProvider(dateKey));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrisi'),
        actions: [
          IconButton(
            tooltip: 'Hitung Kalori dari Foto',
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () => context.push('/photo-calorie?dateKey=$dateKey'),
          ),
          IconButton(
            tooltip: 'Meal Planner',
            icon: const Icon(Icons.calendar_view_week_outlined),
            onPressed: () => context.push('/meal-planner'),
          ),
          IconButton(
            tooltip: 'Salin Kemarin',
            icon: const Icon(Icons.copy_all_outlined),
            onPressed: () async {
              final prev = IdFormatters.dateKey(
                  _selectedDate.subtract(const Duration(days: 1)));
              final count = await ref
                  .read(foodRepositoryProvider)
                  .copyDayEntries(prev, dateKey);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('Disalin $count catatan dari kemarin.')),
                );
              }
            },
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'custom_food') {
                _showAddCustomFoodDialog(context, dateKey: dateKey);
              }
              if (v == 'my_foods') {
                _showMyFoodsSheet(context, dateKey);
              }
              if (v == 'quick_kcal') {
                _showQuickCalorieOnlyDialog(context, dateKey, 'makan_siang');
              }
              if (v == 'csv_import') {
                _showCsvImportDialog(context);
              }
              if (v == 'recipe') {
                _showRecipeDialog(context, dateKey);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                  value: 'custom_food', child: Text('Tambah Makanan Sendiri')),
              PopupMenuItem(
                  value: 'my_foods', child: Text('Kelola Makanan Saya')),
              PopupMenuItem(
                  value: 'quick_kcal',
                  child: Text('Catat Kalori Saja (Cepat)')),
              PopupMenuItem(
                  value: 'recipe', child: Text('Buat Resep Multi-Bahan')),
              PopupMenuItem(
                  value: 'csv_import',
                  child: Text('Impor CSV Pangan (TKPI/Lokal)')),
            ],
          ),
        ],
      ),
      body: entriesAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, _) => ErrorStateView(
          message: 'Gagal memuat diary: $e',
          onRetry: () => ref.invalidate(dailyDiaryEntriesProvider(dateKey)),
        ),
        data: (entries) {
          final summary = summaryAsync.valueOrNull ??
              FoodRepository.aggregateEntries(dateKey, entries);
          final calorieHidden = profile?.calorieHiddenMode ?? false;
          final gap = FoodRecommendationService.computeGap(
            target: target,
            summary: summary,
            calorieHiddenMode: calorieHidden,
          );

          return ListView(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            children: [
              // Date Switcher
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => setState(() => _selectedDate =
                        _selectedDate.subtract(const Duration(days: 1))),
                  ),
                  Text(
                    IdFormatters.displayDate(_selectedDate),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => setState(() => _selectedDate =
                        _selectedDate.add(const Duration(days: 1))),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildSummaryCard(summary, target, gap, calorieHidden),
              const SizedBox(height: 12),
              _buildRecommendationSection(
                  profile, target, summary, calorieHidden, dateKey),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Waktu makan',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  TextButton.icon(
                    onPressed: () =>
                        context.push('/photo-calorie?dateKey=$dateKey'),
                    icon: const Icon(Icons.camera_alt_outlined, size: 18),
                    label: const Text('Dari Foto'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ..._mealSlots.map((slot) {
                final slotEntries =
                    entries.where((e) => e.mealSlot == slot.$1).toList();
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(slot.$2,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextButton(
                                  onPressed: () => _showAddCustomFoodDialog(
                                      context,
                                      dateKey: dateKey,
                                      mealSlot: slot.$1),
                                  child: const Text('Input Sendiri',
                                      style: TextStyle(fontSize: 12)),
                                ),
                                TextButton.icon(
                                  onPressed: () => _showFoodSearchSheet(
                                      context, dateKey, slot.$1),
                                  icon: const Icon(Icons.add, size: 18),
                                  label: const Text('Tambah'),
                                ),
                              ],
                            ),
                          ],
                        ),
                        if (slotEntries.isEmpty)
                          const Text(
                            'Belum ada catatan',
                            style: TextStyle(
                                fontSize: 12, color: AppTokens.textSecondary),
                          )
                        else
                          ...slotEntries.map((e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Row(
                                  children: [
                                    Expanded(child: Text(e.foodNameSnapshot)),
                                    DataSourceBadge(source: e.dataSource),
                                  ],
                                ),
                                subtitle: Text(
                                  '${e.grams} g · ${calorieHidden ? 'Mode porsi' : (e.estimatedKcalMin != null && e.estimatedKcalMax != null ? '${e.estimatedKcalMin}–${e.estimatedKcalMax} kkal (est.)' : IdFormatters.formatNullableKcal(e.kcal))} · P ${e.proteinGX10 != null ? '${IdFormatters.decimal1FromX10(e.proteinGX10!)} g' : '-'}'
                                  '${e.confidenceLevel == 'low' ? ' · Kepercayaan rendah' : ''}',
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined,
                                          size: 18),
                                      onPressed: () =>
                                          _showEditGramsDialog(context, e),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          size: 18),
                                      onPressed: () => ref
                                          .read(foodRepositoryProvider)
                                          .deleteDiaryEntry(e),
                                    ),
                                  ],
                                ),
                              )),
                      ],
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(
    DailyNutritionSummary summary,
    NutritionTarget? target,
    NutritionGap gap,
    bool calorieHidden,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ringkasan hari ini',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 8),
            if (!summary.hasAnyLog)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Belum ada catatan (bukan 0 konsumsi).',
                  style:
                      TextStyle(color: AppTokens.textSecondary, fontSize: 12),
                ),
              ),
            if (gap.isPortionOnlyMode)
              BalancedPlateDiagram(
                proteinG: summary.proteinG,
                carbsG: summary.carbsG,
                veggiesG: summary.fiberG * 4,
                fruitG: summary.fiberG * 2,
              )
            else ...[
              MacroStackedBar(
                proteinG: summary.proteinG,
                carbsG: summary.carbsG,
                fatG: summary.fatG,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _metricChip(
                      'Porsi tercatat', '${summary.portionCount} porsi', null),
                  _metricChip(
                      'Kalori',
                      '${summary.totalKcal} / ${target?.targetKcal ?? '-'} kkal',
                      gap.remainingKcal),
                  _metricChip(
                      'Protein',
                      '${summary.proteinG} / ${target?.proteinG ?? '-'} g',
                      gap.remainingProteinG),
                  _metricChip(
                      'Karbo',
                      '${summary.carbsG} / ${target?.carbsG ?? '-'} g',
                      gap.remainingCarbsG),
                  _metricChip(
                      'Lemak',
                      '${summary.fatG} / ${target?.fatG ?? '-'} g',
                      gap.remainingFatG),
                  _metricChip(
                      'Serat',
                      '${summary.fiberG} / ${target?.fiberG ?? '-'} g',
                      gap.remainingFiberG),
                ],
              ),
              if (summary.unknownProteinCount > 0 ||
                  summary.hasUnknownFiber ||
                  summary.hasUnknownKcal)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    [
                      if (summary.unknownProteinCount > 0)
                        '${summary.unknownProteinCount} item tanpa data protein',
                      if (summary.unknownKcalCount > 0)
                        '${summary.unknownKcalCount} item tanpa data kalori',
                      if (summary.unknownFiberCount > 0)
                        '${summary.unknownFiberCount} item tanpa data serat',
                    ].join(' · '),
                    style: const TextStyle(
                        fontSize: 11, color: AppTokens.textSecondary),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _metricChip(String label, String progress, int? remaining) {
    final remText = remaining == null
        ? ''
        : (remaining >= 0 ? 'Sisa $remaining' : 'Deviasi +${remaining.abs()}');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppTokens.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: AppTokens.textSecondary)),
          Text(progress,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          if (remText.isNotEmpty)
            Text(remText,
                style: const TextStyle(
                    fontSize: 11, color: AppTokens.neutralDeviation)),
        ],
      ),
    );
  }

  Widget _buildRecommendationSection(
    UserProfile? profile,
    NutritionTarget? target,
    DailyNutritionSummary summary,
    bool calorieHidden,
    String dateKey,
  ) {
    return FutureBuilder<List<FoodItem>>(
      future: ref.read(foodRepositoryProvider).searchFoods(''),
      builder: (context, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final foods = snap.data!;
        final allergies = profile == null
            ? <String>[]
            : (jsonDecode(profile.allergiesJson) as List)
                .map((e) => '$e')
                .toList();

        final result = FoodRecommendationService().recommend(
          allFoods: foods,
          defaultServingGramsByFoodId: {for (final f in foods) f.id: 100},
          target: target,
          summary: summary,
          calorieHiddenMode: calorieHidden,
          allergies: allergies,
          noCookOnly: _noCookOnly,
          maxBudgetIdr: _maxBudgetIdr,
        );

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Rekomendasi Makanan Berikutnya',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    FilterChip(
                      label: const Text('Tanpa masak',
                          style: TextStyle(fontSize: 12)),
                      selected: _noCookOnly,
                      onSelected: (v) => setState(() => _noCookOnly = v),
                    ),
                  ],
                ),
                if (result.compromiseNote != null) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTokens.infoBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(result.compromiseNote!,
                        style: const TextStyle(fontSize: 12)),
                  ),
                ],
                if (result.alternatives.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(result.statusMessage ?? 'Tidak ada kandidat.'),
                  )
                else
                  ...result.alternatives.map((rec) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                            '${rec.food.name} (${rec.recommendedGrams} g)'),
                        subtitle: Text(rec.scoreReason),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            DataSourceBadge(source: rec.dataSource),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline,
                                  color: AppTokens.primary),
                              onPressed: () async {
                                final hour = DateTime.now().hour;
                                final slot = hour < 10
                                    ? 'sarapan'
                                    : (hour < 15
                                        ? 'makan_siang'
                                        : (hour < 18
                                            ? 'snack_sore'
                                            : 'makan_malam'));
                                await ref
                                    .read(foodRepositoryProvider)
                                    .logFoodEntry(
                                      dateKey: dateKey,
                                      mealSlot: slot,
                                      food: rec.food,
                                      grams: rec.recommendedGrams,
                                    );
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content:
                                            Text('${rec.food.name} dicatat.')),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      )),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showFoodSearchSheet(
      BuildContext context, String dateKey, String mealSlot) {
    final searchCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          builder: (_, scrollCtrl) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: searchCtrl,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText:
                        'Cari makanan Indonesia (nasi, ayam, tempe, warteg...)',
                  ),
                  onChanged: (_) => setModalState(() {}),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(ctx);
                          _showAddCustomFoodDialog(context,
                              dateKey: dateKey, mealSlot: mealSlot);
                        },
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Tambah makanan sendiri'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _showQuickCalorieOnlyDialog(context, dateKey, mealSlot);
                      },
                      child: const Text('Kalori saja'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: FutureBuilder<List<FoodItem>>(
                    future: ref
                        .read(foodRepositoryProvider)
                        .searchFoods(searchCtrl.text),
                    builder: (_, snap) {
                      final items = snap.data ?? [];
                      if (items.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                  'Makanan tidak ditemukan di database.'),
                              const SizedBox(height: 8),
                              FilledButton.icon(
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  _showAddCustomFoodDialog(
                                    context,
                                    dateKey: dateKey,
                                    mealSlot: mealSlot,
                                    initialName: searchCtrl.text.trim(),
                                  );
                                },
                                icon: const Icon(Icons.add),
                                label: const Text('Tambah Makanan Sendiri'),
                              ),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        controller: scrollCtrl,
                        itemCount: items.length,
                        itemBuilder: (_, i) {
                          final f = items[i];
                          return ListTile(
                            title: Row(
                              children: [
                                Expanded(child: Text(f.name)),
                                if (f.isMyFood)
                                  const DataSourceBadge(source: 'user_entered'),
                              ],
                            ),
                            subtitle: Text(
                              'Per 100g: ${IdFormatters.formatNullableKcal(f.kcalPer100g)} • P ${f.proteinGX10Per100g != null ? IdFormatters.decimal1FromX10(f.proteinGX10Per100g!) : '?'}g',
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                  f.isFavorite ? Icons.star : Icons.star_border,
                                  color: AppTokens.warning),
                              onPressed: () async {
                                await ref
                                    .read(foodRepositoryProvider)
                                    .toggleFavorite(f.id, !f.isFavorite);
                                setModalState(() {});
                              },
                            ),
                            onTap: () {
                              Navigator.pop(ctx);
                              _showPortionPickerDialog(
                                  context, dateKey, mealSlot, f);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showPortionPickerDialog(
      BuildContext context, String dateKey, String mealSlot, FoodItem food) {
    final gramsCtrl = TextEditingController(text: '100');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(food.name),
        content: FutureBuilder<List<FoodPortion>>(
          future: ref.read(foodRepositoryProvider).getPortionsForFood(food.id),
          builder: (_, snap) {
            final portions = snap.data ?? [];
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (portions.isNotEmpty) ...[
                  const Text('Pilih porsi rumah tangga:',
                      style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: portions
                        .map((p) => ActionChip(
                              label: Text('${p.label} (${p.grams}g)'),
                              onPressed: () => gramsCtrl.text = '${p.grams}',
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: gramsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Jumlah gram'),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final g = int.tryParse(gramsCtrl.text.trim()) ?? 100;
              await ref.read(foodRepositoryProvider).logFoodEntry(
                    dateKey: dateKey,
                    mealSlot: mealSlot,
                    food: food,
                    grams: g > 0 ? g : 100,
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showEditGramsDialog(BuildContext context, FoodDiaryEntry entry) {
    final ctrl = TextEditingController(text: '${entry.grams}');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Ubah porsi ${entry.foodNameSnapshot}'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Gram baru'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final g = int.tryParse(ctrl.text.trim());
              if (g != null && g > 0) {
                await ref
                    .read(foodRepositoryProvider)
                    .updateDiaryEntryGrams(entry, g);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Perbarui'),
          ),
        ],
      ),
    );
  }

  void _showAddCustomFoodDialog(
    BuildContext context, {
    required String dateKey,
    String mealSlot = 'makan_siang',
    String initialName = '',
    FoodItem? existing,
  }) {
    final nameCtrl = TextEditingController(text: existing?.name ?? initialName);
    final gramsCtrl = TextEditingController(text: '100');
    final portionLabelCtrl = TextEditingController(text: 'porsi');
    final kcalCtrl =
        TextEditingController(text: existing?.kcalPer100g?.toString() ?? '');
    final protCtrl = TextEditingController(
        text: existing?.proteinGX10Per100g != null
            ? '${existing!.proteinGX10Per100g! / 10}'
            : '');
    final carbCtrl = TextEditingController(
        text: existing?.carbsGX10Per100g != null
            ? '${existing!.carbsGX10Per100g! / 10}'
            : '');
    final fatCtrl = TextEditingController(
        text: existing?.fatGX10Per100g != null
            ? '${existing!.fatGX10Per100g! / 10}'
            : '');
    final fiberCtrl = TextEditingController(
        text: existing?.fiberGX10Per100g != null
            ? '${existing!.fiberGX10Per100g! / 10}'
            : '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');

    String category = existing?.category ?? 'pokok';
    String state = existing?.state ?? 'cooked';
    bool saveToMyFoods = true;
    String? warningMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(existing == null
              ? 'Tambah Makanan Sendiri'
              : 'Ubah Makanan Saya'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                    controller: nameCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Nama makanan *')),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: category,
                        decoration:
                            const InputDecoration(labelText: 'Kategori'),
                        items: const [
                          DropdownMenuItem(
                              value: 'pokok', child: Text('Pokok')),
                          DropdownMenuItem(
                              value: 'protein_hewani',
                              child: Text('Protein Hewani')),
                          DropdownMenuItem(
                              value: 'protein_nabati',
                              child: Text('Protein Nabati')),
                          DropdownMenuItem(
                              value: 'sayur', child: Text('Sayur')),
                          DropdownMenuItem(value: 'buah', child: Text('Buah')),
                          DropdownMenuItem(
                              value: 'warung', child: Text('Warung')),
                          DropdownMenuItem(
                              value: 'snack', child: Text('Snack')),
                          DropdownMenuItem(
                              value: 'minuman', child: Text('Minuman')),
                        ],
                        onChanged: (v) =>
                            setModalState(() => category = v ?? 'pokok'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: state,
                        decoration: const InputDecoration(labelText: 'Kondisi'),
                        items: const [
                          DropdownMenuItem(value: 'raw', child: Text('Mentah')),
                          DropdownMenuItem(
                              value: 'cooked', child: Text('Matang')),
                          DropdownMenuItem(
                              value: 'ready', child: Text('Siap santap')),
                        ],
                        onChanged: (v) =>
                            setModalState(() => state = v ?? 'cooked'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (existing == null)
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: portionLabelCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Ukuran rumah tangga'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: gramsCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                              labelText: 'Berat porsi (g) *'),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 8),
                TextField(
                    controller: kcalCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                        labelText: 'Kalori untuk porsi di atas (kkal)')),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                        child: TextField(
                            controller: protCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: const InputDecoration(
                                labelText: 'Protein (g)'))),
                    const SizedBox(width: 6),
                    Expanded(
                        child: TextField(
                            controller: carbCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration:
                                const InputDecoration(labelText: 'Karbo (g)'))),
                    const SizedBox(width: 6),
                    Expanded(
                        child: TextField(
                            controller: fatCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration:
                                const InputDecoration(labelText: 'Lemak (g)'))),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                    controller: fiberCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                        labelText: 'Serat (g, kosong = unknown)')),
                const SizedBox(height: 8),
                TextField(
                    controller: notesCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Catatan (opsional)')),
                if (existing == null)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                        'Simpan ke "Makanan Saya" untuk dipakai ulang',
                        style: TextStyle(fontSize: 13)),
                    value: saveToMyFoods,
                    onChanged: (v) =>
                        setModalState(() => saveToMyFoods = v ?? true),
                  ),
                if (warningMsg != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(warningMsg!,
                        style: const TextStyle(
                            fontSize: 12, color: AppTokens.warning)),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                final refGrams = existing == null
                    ? (int.tryParse(gramsCtrl.text.trim()) ?? 0)
                    : 100;
                double? parseD(String s) => s.trim().isEmpty
                    ? null
                    : double.tryParse(s.trim().replaceAll(',', '.'));
                final kcal = int.tryParse(kcalCtrl.text.trim());
                final p = parseD(protCtrl.text);
                final c = parseD(carbCtrl.text);
                final f = parseD(fatCtrl.text);
                final fb = parseD(fiberCtrl.text);

                final val = FoodRepository.validateCustomFood(
                  name: nameCtrl.text,
                  referenceGrams: refGrams,
                  kcalForPortion: kcal,
                  proteinGForPortion: p,
                  carbsGForPortion: c,
                  fatGForPortion: f,
                  fiberGForPortion: fb,
                );

                if (!val.isValid) {
                  setModalState(() => warningMsg = val.errorMessage);
                  return;
                }
                if (val.macroMismatchWarning != null && warningMsg == null) {
                  setModalState(() => warningMsg =
                      '${val.macroMismatchWarning} Tekan Simpan lagi jika sudah yakin.');
                  return;
                }

                int? to100gX10(double? d) =>
                    d == null ? null : ((d * 100 / refGrams) * 10).round();
                final repo = ref.read(foodRepositoryProvider);

                if (existing != null) {
                  await repo.updateCustomFood(
                    foodId: existing.id,
                    name: nameCtrl.text,
                    category: category,
                    state: state,
                    kcalPer100g: val.resolvedKcalPer100g,
                    proteinGX10Per100g: to100gX10(p),
                    carbsGX10Per100g: to100gX10(c),
                    fatGX10Per100g: to100gX10(f),
                    fiberGX10Per100g: to100gX10(fb),
                    notes: notesCtrl.text.trim(),
                  );
                } else if (saveToMyFoods) {
                  final id = await repo.addCustomFood(
                    name: nameCtrl.text,
                    category: category,
                    state: state,
                    kcalPer100g: val.resolvedKcalPer100g,
                    proteinGX10Per100g: to100gX10(p),
                    carbsGX10Per100g: to100gX10(c),
                    fatGX10Per100g: to100gX10(f),
                    fiberGX10Per100g: to100gX10(fb),
                    portionLabel: portionLabelCtrl.text,
                    portionGrams: refGrams,
                    isMyFood: true,
                    notes: notesCtrl.text.trim(),
                  );
                  final foods =
                      await repo.searchFoods(nameCtrl.text, myFoodsOnly: true);
                  final created =
                      foods.where((item) => item.id == id).firstOrNull;
                  if (created != null) {
                    await repo.logFoodEntry(
                      dateKey: dateKey,
                      mealSlot: mealSlot,
                      food: created,
                      grams: refGrams,
                    );
                  }
                } else {
                  await repo.logOneTimeManualEntry(
                    dateKey: dateKey,
                    mealSlot: mealSlot,
                    name: nameCtrl.text,
                    grams: refGrams,
                    kcal: kcal ?? ((p! * 4 + c! * 4 + f! * 9).round()),
                    proteinGX10: p != null ? (p * 10).round() : null,
                    carbsGX10: c != null ? (c * 10).round() : null,
                    fatGX10: f != null ? (f * 10).round() : null,
                    fiberGX10: fb != null ? (fb * 10).round() : null,
                    notes: notesCtrl.text.trim(),
                  );
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showQuickCalorieOnlyDialog(
      BuildContext context, String dateKey, String mealSlot) {
    final nameCtrl = TextEditingController(text: 'Catatan Cepat');
    final kcalCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Catat Kalori Saja (Cepat)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ditandai sebagai user-entered dengan tingkat kepercayaan rendah karena tanpa rincian makro.',
              style: TextStyle(fontSize: 12, color: AppTokens.textSecondary),
            ),
            const SizedBox(height: 8),
            TextField(
                controller: nameCtrl,
                decoration:
                    const InputDecoration(labelText: 'Nama makanan/catatan')),
            const SizedBox(height: 8),
            TextField(
                controller: kcalCtrl,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: 'Total kalori (kkal) *')),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final kcal = int.tryParse(kcalCtrl.text.trim());
              if (kcal == null || kcal < 0) return;
              await ref.read(foodRepositoryProvider).logOneTimeManualEntry(
                    dateKey: dateKey,
                    mealSlot: mealSlot,
                    name: nameCtrl.text.trim().isEmpty
                        ? 'Catatan Kalori'
                        : nameCtrl.text.trim(),
                    grams: 100,
                    kcal: kcal,
                    confidenceLevel: 'low',
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showMyFoodsSheet(BuildContext context, String dateKey) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => FutureBuilder<List<FoodItem>>(
          future: ref
              .read(foodRepositoryProvider)
              .searchFoods('', myFoodsOnly: true),
          builder: (_, snap) {
            final items = snap.data ?? [];
            if (items.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Belum ada item di Makanan Saya.')),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final f = items[i];
                return ListTile(
                  title: Text(f.name),
                  subtitle: Text('Per 100g: ${f.kcalPer100g ?? '?'} kkal'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _showAddCustomFoodDialog(context,
                              dateKey: dateKey, existing: f);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: AppTokens.danger),
                        onPressed: () async {
                          await ref
                              .read(foodRepositoryProvider)
                              .deleteCustomFood(f.id);
                          setModalState(() {});
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showCsvImportDialog(BuildContext context) {
    final csvCtrl = TextEditingController(
      text:
          'name,alt_names,category,state,kcal_per_100g,protein_g_per_100g,carbs_g_per_100g,fat_g_per_100g,fiber_g_per_100g,sodium_mg_per_100g,serving_name,serving_grams,source_label\n'
          'Lele Goreng,ikan lele,protein_hewani,cooked,240,17.5,2.0,18.0,,,ekor,85,TKPI Lokal Pengguna',
    );
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Impor CSV Pangan'),
        content: TextField(
          controller: csvCtrl,
          maxLines: 6,
          decoration:
              const InputDecoration(hintText: 'Tempel baris CSV di sini'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final count = await ref
                  .read(foodSeedServiceProvider)
                  .importFromCsv(csvCtrl.text);
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('Berhasil mengimpor $count item pangan.')),
                );
              }
            },
            child: const Text('Impor'),
          ),
        ],
      ),
    );
  }

  void _showRecipeDialog(BuildContext context, String dateKey) {
    final nameCtrl = TextEditingController();
    final servCtrl = TextEditingController(text: '2');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Buat Resep Cepat (Nasi + Dada Ayam)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                    labelText: 'Nama resep (mis. Rice Bowl Rumahan)')),
            const SizedBox(height: 8),
            TextField(
                controller: servCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jumlah porsi')),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final foods =
                  await ref.read(foodRepositoryProvider).searchFoods('');
              if (foods.length < 2) return;
              final nasi = foods.firstWhere((f) => f.name.contains('Nasi'),
                  orElse: () => foods[0]);
              final ayam = foods.firstWhere((f) => f.name.contains('Ayam'),
                  orElse: () => foods[1]);
              await ref.read(foodRepositoryProvider).createRecipeAndLog(
                    recipeName: nameCtrl.text.trim().isEmpty
                        ? 'Resep Saya'
                        : nameCtrl.text.trim(),
                    servings: int.tryParse(servCtrl.text) ?? 2,
                    ingredients: [(nasi, 300), (ayam, 200)],
                    dateKey: dateKey,
                    mealSlot: 'makan_siang',
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Simpan & Catat 1 Porsi'),
          ),
        ],
      ),
    );
  }
}
