import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../../routine/data/routine_repository.dart';
import '../data/workout_repository.dart';
import '../domain/sport_options_service.dart';

class SportOptionsScreen extends ConsumerStatefulWidget {
  const SportOptionsScreen({super.key});

  @override
  ConsumerState<SportOptionsScreen> createState() => _SportOptionsScreenState();
}

class _SportOptionsScreenState extends ConsumerState<SportOptionsScreen> {
  String _selectedCategory = '';
  int _availableMinutes = 30;
  final _painCtrl = TextEditingController();

  static const _categories = <(String key, String label)>[
    ('', 'Semua'),
    ('strength', 'Kekuatan'),
    ('cardio', 'Kardio'),
    ('recreation', 'Rekreasi'),
    ('mobility', 'Mobilitas'),
    ('yoga_core', 'Yoga/Core'),
    ('recovery', 'Recovery'),
    ('office_micro', 'Kantor 3–10m'),
  ];

  @override
  void dispose() {
    _painCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(activeProfileProvider).valueOrNull;
    final weekSessions =
        ref.watch(thisWeekWorkoutSessionsProvider).valueOrNull ?? [];
    final weeklyProgress =
        SportOptionsService.calculateWeeklyProgress(weekSessions);

    final recs = SportOptionsService.recommend(
      bodyConditionChoice: profile?.bodyConditionChoice,
      workdayMode: profile?.workdayMode ?? 'normal',
      availableMinutes: _availableMinutes,
      weeklyProgress: weeklyProgress,
      painArea: _painCtrl.text,
      preferredWorkoutMode: profile?.preferredWorkoutMode ?? 'home',
    );

    final filteredCatalog = SportOptionsService.catalog
        .where(
            (o) => _selectedCategory.isEmpty || o.category == _selectedCategory)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Olahraga & Rekomendasi')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          // Progres Mingguan Menuju Acuan WHO
          Card(
            color: AppTokens.dataHueTint,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Progres Mingguan Menuju Acuan WHO',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(
                      '• Aktivitas Sedang/Kardio: ${weeklyProgress.cardioMinutesThisWeek} / ${weeklyProgress.cardioTargetMin}–${weeklyProgress.cardioTargetMax} menit'),
                  LinearProgressIndicator(
                    value: (weeklyProgress.cardioMinutesThisWeek /
                            weeklyProgress.cardioTargetMin)
                        .clamp(0.0, 1.0),
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  const SizedBox(height: 6),
                  Text(
                      '• Penguatan Otot: ${weeklyProgress.strengthDaysThisWeek} / ${weeklyProgress.strengthTargetDays} hari'),
                  const SizedBox(height: 4),
                  Text(weeklyProgress.sourceNote,
                      style: const TextStyle(
                          fontSize: 11, color: AppTokens.textSecondary)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter waktu & nyeri untuk rekomendasi
          Row(
            children: [
              const Text('Waktu tersedia: ',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _availableMinutes,
                items: const [
                  DropdownMenuItem(value: 10, child: Text('10 menit')),
                  DropdownMenuItem(value: 20, child: Text('20 menit')),
                  DropdownMenuItem(value: 30, child: Text('30 menit')),
                  DropdownMenuItem(value: 45, child: Text('45 menit')),
                ],
                onChanged: (v) => setState(() => _availableMinutes = v ?? 30),
              ),
            ],
          ),
          TextField(
            controller: _painCtrl,
            decoration: const InputDecoration(
              labelText: 'Keluhan nyeri (opsional, mis. lutut / bahu)',
              isDense: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          const Text('Rekomendasi Olahraga untuk Anda',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          ...recs.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(r.option.icon, color: AppTokens.primary),
                  title: Text('${r.option.name} (~${r.suggestedMinutes} mnt)'),
                  subtitle: Text(r.reason),
                  trailing: FilledButton.tonal(
                    onPressed: () => _showLogOrScheduleDialog(context, r.option,
                        defaultMins: r.suggestedMinutes),
                    child: const Text('Pilih'),
                  ),
                ),
              )),
          const SizedBox(height: 14),
          const Text('Semua Kategori Olahraga',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories
                  .map((c) => Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: FilterChip(
                          label: Text(c.$2),
                          selected: _selectedCategory == c.$1,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = c.$1),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          ...filteredCatalog.map((opt) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(opt.icon, color: AppTokens.textSecondary),
                  title: Text(opt.name,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    '${opt.categoryLabel} • ${opt.suggestedDurationMinutes} mnt • ${opt.location}\n'
                    'Manfaat: ${opt.benefits}\n'
                    'Keselamatan: ${opt.safetyWarning}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle_outline,
                        color: AppTokens.primary),
                    onPressed: () => _showLogOrScheduleDialog(context, opt),
                  ),
                ),
              )),
        ],
      ),
    );
  }

  void _showLogOrScheduleDialog(BuildContext context, SportOption opt,
      {int? defaultMins}) {
    final durCtrl = TextEditingController(
        text: '${defaultMins ?? opt.suggestedDurationMinutes}');
    final notesCtrl = TextEditingController();
    int rpe = 5;
    bool pain = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(opt.name),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(opt.description, style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 8),
                Text('Peringatan: ${opt.safetyWarning}',
                    style: const TextStyle(
                        fontSize: 12, color: AppTokens.warning)),
                const SizedBox(height: 10),
                TextField(
                  controller: durCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Durasi aktual (menit)'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  value: rpe,
                  decoration: const InputDecoration(
                      labelText: 'Intensitas / RPE (1–10)'),
                  items: [2, 3, 4, 5, 6, 7, 8, 9]
                      .map((v) => DropdownMenuItem(
                          value: v, child: Text('RPE $v / 10')))
                      .toList(),
                  onChanged: (v) => setModalState(() => rpe = v ?? 5),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Ada rasa nyeri saat/setelah aktivitas'),
                  value: pain,
                  onChanged: (v) => setModalState(() => pain = v ?? false),
                ),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Catatan sesi (opsional)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                final dateKey = IdFormatters.dateKey(DateTime.now());
                await ref
                    .read(routineRepositoryProvider)
                    .ensureDefaultRoutineForDate(dateKey, 'normal');
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content:
                            Text('${opt.name} dijadwalkan untuk hari ini.')),
                  );
                }
              },
              child: const Text('Jadwalkan'),
            ),
            FilledButton(
              onPressed: () async {
                final mins = int.tryParse(durCtrl.text.trim()) ??
                    opt.suggestedDurationMinutes;
                await ref
                    .read(workoutRepositoryProvider)
                    .logSportActivitySession(
                      dateKey: IdFormatters.dateKey(DateTime.now()),
                      sportSlug: opt.slug,
                      activityCategory: opt.category,
                      durationMinutes:
                          mins > 0 ? mins : opt.suggestedDurationMinutes,
                      rpe: rpe,
                      painReported: pain,
                      notes: notesCtrl.text.trim(),
                    );
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(
                            '${opt.name} ($mins mnt) dicatat ke riwayat.')),
                  );
                }
              },
              child: const Text('Catat Selesai'),
            ),
          ],
        ),
      ),
    );
  }
}
