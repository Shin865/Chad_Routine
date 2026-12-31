import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../data/routine_repository.dart';
import 'skip_reason_sheet.dart';

class RoutineScreen extends ConsumerStatefulWidget {
  const RoutineScreen({super.key});

  @override
  ConsumerState<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends ConsumerState<RoutineScreen> {
  DateTime _selectedDate = DateTime.now();
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final profile =
          await ref.read(profileRepositoryProvider).getActiveProfile();
      if (!mounted) return;
      final key = IdFormatters.dateKey(_selectedDate);
      await ref
          .read(routineRepositoryProvider)
          .ensureDefaultRoutineForDate(key, profile?.workdayMode ?? 'normal');
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _addMinutes(String hhmm, int minutes) {
    final parts = hhmm.split(':');
    if (parts.length != 2) return '-';
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return '-';
    final total = h * 60 + m + minutes;
    final eh = (total ~/ 60) % 24;
    final em = total % 60;
    return '${eh.toString().padLeft(2, '0')}:${em.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final todayKey = IdFormatters.dateKey(DateTime.now());
    final selectedKey = IdFormatters.dateKey(_selectedDate);
    final routinesAsync = ref.watch(dailyRoutinesProvider(selectedKey));

    final stripDays = List.generate(
      7,
      (i) => DateTime.now().add(Duration(days: i - 2)),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rutinitas'),
        actions: [
          IconButton(
            tooltip: 'Tambah rutinitas',
            icon: const Icon(AppIcons.add),
            onPressed: () => _showAddRoutineDialog(context, selectedKey),
          ),
        ],
      ),
      body: routinesAsync.when(
        loading: () => const LoadingStateView(),
        error: (_, __) => Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: ErrorStateView(
            message: 'Gagal memuat rutinitas.',
            onRetry: () => ref.invalidate(dailyRoutinesProvider(selectedKey)),
          ),
        ),
        data: (allRoutines) {
          final q = _searchCtrl.text.trim().toLowerCase();
          final items = q.isEmpty
              ? allRoutines
              : allRoutines
                  .where((r) =>
                      r.title.toLowerCase().contains(q) ||
                      r.category.toLowerCase().contains(q))
                  .toList();

          final remaining = allRoutines
              .where((r) => r.status != 'completed' && r.status != 'skipped')
              .length;

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.spaceLg,
              AppTokens.spaceSm,
              AppTokens.spaceLg,
              AppTokens.spaceXl,
            ),
            children: [
              Text(
                IdFormatters.displayDate(_selectedDate),
                style: const TextStyle(
                  fontSize: AppTokens.fsSmall,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$remaining aktivitas tersisa',
                style: const TextStyle(
                  fontSize: AppTokens.fsTitle,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textPrimary,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),

              // Strip tanggal horizontal (chip hari, terpilih = abu netral, hari ini bertanda titik lime kecil)
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: stripDays.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final d = stripDays[i];
                    final k = IdFormatters.dateKey(d);
                    final isSelected = k == selectedKey;
                    final isToday = k == todayKey;
                    return InkWell(
                      borderRadius:
                          BorderRadius.circular(AppTokens.radiusControl),
                      onTap: () async {
                        setState(() => _selectedDate = d);
                        final profile = await ref
                            .read(profileRepositoryProvider)
                            .getActiveProfile();
                        await ref
                            .read(routineRepositoryProvider)
                            .ensureDefaultRoutineForDate(
                              k,
                              profile?.workdayMode ?? 'normal',
                            );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTokens.activeNavPill
                              : AppTokens.surface,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusControl),
                          border: Border.all(
                            color: isSelected
                                ? AppTokens.textPrimary
                                : AppTokens.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isToday) ...[
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: AppTokens.dataHue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                            ],
                            Text(
                              isToday ? 'Hari ini' : '${d.day}/${d.month}',
                              style: TextStyle(
                                fontSize: AppTokens.fsSmall,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected
                                    ? AppTokens.textPrimary
                                    : AppTokens.textSecondary,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),

              if (allRoutines.length > 10) ...[
                TextField(
                  controller: _searchCtrl,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(AppIcons.search, size: 18),
                    hintText: 'Cari aktivitas',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: AppTokens.spaceMd),
              ],

              if (items.isEmpty)
                const EmptyStateView(
                  title: 'Belum ada aktivitas',
                  subtitle: 'Tambah rutinitas baru untuk tanggal ini.',
                )
              else
                ...items.map((r) => Padding(
                      padding: const EdgeInsets.only(bottom: AppTokens.spaceMd),
                      child: _RoutineCard(
                        item: r,
                        endTime:
                            _addMinutes(r.scheduledTime, r.durationMinutes),
                        onTap: () => _showDetailSheet(context, r),
                        onComplete: () async {
                          HapticFeedback.lightImpact();
                          await ref
                              .read(routineRepositoryProvider)
                              .updateStatus(r.id, 'completed');
                        },
                        onSkip: () async {
                          await showSkipReasonBottomSheet(
                            context: context,
                            ref: ref,
                            dateKey: selectedKey,
                            targetKind: 'routine',
                            itemTitle: r.title,
                            routineId: r.id,
                          );
                        },
                      ),
                    )),
            ],
          );
        },
      ),
    );
  }

  void _showDetailSheet(BuildContext context, DailyRoutine r) {
    final endTime = _addMinutes(r.scheduledTime, r.durationMinutes);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                r.title,
                style: const TextStyle(
                  fontSize: AppTokens.fsSection,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${r.scheduledTime} – $endTime · ${r.durationMinutes} mnt · ${r.category}',
                style: const TextStyle(
                  fontSize: AppTokens.fsSmall,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                r.description,
                style: const TextStyle(
                  fontSize: AppTokens.fsBody,
                  color: AppTokens.textPrimary,
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        HapticFeedback.lightImpact();
                        Navigator.pop(ctx);
                        await ref
                            .read(routineRepositoryProvider)
                            .updateStatus(r.id, 'completed');
                      },
                      child: const Text('Selesai'),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await showSkipReasonBottomSheet(
                          context: context,
                          ref: ref,
                          dateKey: r.dateKey,
                          targetKind: 'routine',
                          itemTitle: r.title,
                          routineId: r.id,
                        );
                      },
                      child: const Text('Lewati'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddRoutineDialog(BuildContext context, String dateKey) {
    final titleCtrl = TextEditingController();
    final timeCtrl = TextEditingController(text: '16:00');
    final durCtrl = TextEditingController(text: '20');
    final descCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah rutinitas'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LabeledField(
                label: 'Judul',
                child: TextField(
                  controller: titleCtrl,
                  decoration:
                      const InputDecoration(hintText: 'Mis. Jalan sore'),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              LabeledField(
                label: 'Jam (HH:MM)',
                child: TextField(
                  controller: timeCtrl,
                  decoration: const InputDecoration(hintText: '16:00'),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              LabeledField(
                label: 'Durasi (menit)',
                child: TextField(
                  controller: durCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(hintText: '20'),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              LabeledField(
                label: 'Langkah singkat',
                child: TextField(
                  controller: descCtrl,
                  decoration:
                      const InputDecoration(hintText: 'Langkah konkret'),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () async {
              if (titleCtrl.text.trim().isEmpty) return;
              final dur = int.tryParse(durCtrl.text) ?? 20;
              await ref.read(routineRepositoryProvider).addCustomRoutine(
                    dateKey: dateKey,
                    title: titleCtrl.text.trim(),
                    category: 'gerak',
                    scheduledTime: timeCtrl.text.trim(),
                    durationMinutes: dur > 0 ? dur : 20,
                    description: descCtrl.text.trim().isEmpty
                        ? titleCtrl.text.trim()
                        : descCtrl.text.trim(),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _RoutineCard extends StatelessWidget {
  final DailyRoutine item;
  final String endTime;
  final VoidCallback onTap;
  final VoidCallback onComplete;
  final VoidCallback onSkip;

  const _RoutineCard({
    required this.item,
    required this.endTime,
    required this.onTap,
    required this.onComplete,
    required this.onSkip,
  });

  Widget _statusPill(String status) {
    return switch (status) {
      'completed' => StatusPill.positive('Selesai'),
      'skipped' => StatusPill.neutral('Dilewati'),
      'rescheduled' => StatusPill.warning('Dijadwal ulang'),
      'partial' => StatusPill.warning('Sebagian'),
      _ => StatusPill.neutral('Terjadwal'),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('routine_${item.id}'),
      background: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: AppTokens.raised,
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
        child: const Text(
          'Selesai',
          style: TextStyle(
            fontSize: AppTokens.fsSmall,
            fontWeight: FontWeight.w600,
            color: AppTokens.textPrimary,
          ),
        ),
      ),
      secondaryBackground: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: AppTokens.raised,
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
        child: const Text(
          'Lewati',
          style: TextStyle(
            fontSize: AppTokens.fsSmall,
            fontWeight: FontWeight.w600,
            color: AppTokens.textPrimary,
          ),
        ),
      ),
      confirmDismiss: (dir) async {
        if (dir == DismissDirection.startToEnd) {
          onComplete();
        } else {
          onSkip();
        }
        return false;
      },
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            border: Border.all(color: AppTokens.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    AppIcons.forRoutineCategory(item.category),
                    size: 18,
                    color: AppTokens.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: AppTokens.fsSection,
                        fontWeight: FontWeight.w600,
                        color: AppTokens.textPrimary,
                      ),
                    ),
                  ),
                  const Icon(
                    AppIcons.chevronRight,
                    size: 20,
                    color: AppTokens.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: AppTokens.fsSmall,
                        color: AppTokens.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _statusPill(item.status),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              const Divider(height: 1, color: AppTokens.rule),
              const SizedBox(height: AppTokens.spaceMd),
              // 3 kolom Mulai | Durasi | Selesai dipisah garis 1 dp
              IntrinsicHeight(
                child: Row(
                  children: [
                    _timeCol('Mulai', item.scheduledTime),
                    const VerticalDivider(
                      width: 24,
                      thickness: 1,
                      color: AppTokens.rule,
                    ),
                    _timeCol('Durasi', '${item.durationMinutes} mnt'),
                    const VerticalDivider(
                      width: 24,
                      thickness: 1,
                      color: AppTokens.rule,
                    ),
                    _timeCol('Selesai', endTime),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _timeCol(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: AppTokens.fsMin,
              color: AppTokens.textFaint,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTheme.tabularNumberStyle.copyWith(
              fontSize: AppTokens.fsBody,
              fontWeight: FontWeight.w500,
              color: AppTokens.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
