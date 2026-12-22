import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../data/food_repository.dart';
import '../data/meal_planner_repository.dart';

class MealPlannerScreen extends ConsumerStatefulWidget {
  const MealPlannerScreen({super.key});

  @override
  ConsumerState<MealPlannerScreen> createState() => _MealPlannerScreenState();
}

class _MealPlannerScreenState extends ConsumerState<MealPlannerScreen> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final dateKey = IdFormatters.dateKey(_selectedDate);
    final planAsync = ref.watch(dailyMealPlanProvider(dateKey));
    final profile = ref.watch(activeProfileProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Planner Harian & Mingguan'),
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.auto_fix_high),
            tooltip: 'Buat Rencana Makan',
            onSelected: (days) async {
              final allergies = profile == null
                  ? <String>[]
                  : (jsonDecode(profile.allergiesJson) as List)
                      .map((e) => '$e')
                      .toList();
              await ref.read(mealPlannerRepositoryProvider).generatePlan(
                    startDate: _selectedDate,
                    days: days,
                    allergies: allergies,
                  );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Rencana makan $days hari dibuat.')),
                );
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 1, child: Text('Buat Rencana 1 Hari')),
              PopupMenuItem(
                  value: 7, child: Text('Buat Rencana 7 Hari (Mingguan)')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(() => _selectedDate =
                      _selectedDate.subtract(const Duration(days: 1))),
                ),
                Text(IdFormatters.displayDate(_selectedDate),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => setState(() => _selectedDate =
                      _selectedDate.add(const Duration(days: 1))),
                ),
              ],
            ),
          ),
          Expanded(
            child: planAsync.when(
              loading: () => const LoadingStateView(),
              error: (e, _) =>
                  ErrorStateView(message: 'Gagal memuat meal plan: $e'),
              data: (items) {
                if (items.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.restaurant_menu,
                    title: 'Belum ada rencana makan',
                    subtitle:
                        'Buat rencana makan harian atau mingguan dari database pangan Anda.',
                    action: FilledButton(
                      onPressed: () async {
                        await ref
                            .read(mealPlannerRepositoryProvider)
                            .generatePlan(
                              startDate: _selectedDate,
                              days: 1,
                            );
                      },
                      child: const Text('Buat Rencana Hari Ini'),
                    ),
                  );
                }

                final totalCost = items.fold<int>(
                    0, (s, i) => s + (i.entry.estimatedCostIdr ?? 0));
                return ListView(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  children: [
                    Card(
                      color: AppTokens.dataHueTint,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'Estimasi biaya harian: ${IdFormatters.idr(totalCost)} • ${items.where((i) => i.entry.isCompleted).length}/${items.length} selesai',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...items.map((item) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: Checkbox(
                              value: item.entry.isCompleted,
                              onChanged: (v) => ref
                                  .read(mealPlannerRepositoryProvider)
                                  .toggleCompleted(item.entry, v ?? false),
                            ),
                            title: Text(
                                '${item.entry.mealSlot.toUpperCase()}: ${item.food.name}'),
                            subtitle: Text(
                              '${item.entry.grams} g • Waktu ${item.food.prepTimeMinutes} mnt • ${item.entry.estimatedCostIdr != null ? IdFormatters.idr(item.entry.estimatedCostIdr!) : 'Harga belum diisi'}',
                            ),
                            trailing: TextButton(
                              onPressed: () => _showSwapDialog(context, item),
                              child: const Text('Ganti'),
                            ),
                          ),
                        )),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showSwapDialog(BuildContext context, MealPlanItemView item) async {
    final foods = await ref.read(foodRepositoryProvider).searchFoods('');
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ganti Menu'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: foods.length,
            itemBuilder: (_, i) {
              final f = foods[i];
              return ListTile(
                title: Text(f.name),
                onTap: () async {
                  await ref
                      .read(mealPlannerRepositoryProvider)
                      .swapMealPlanFood(item.entry, f, item.entry.grams);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
