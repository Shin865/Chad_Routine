import 'dart:io';
import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_visuals.dart';
import '../../../core/widgets/state_views.dart';
import '../../onboarding_profile/data/profile_repository.dart';
import '../../routine/data/routine_repository.dart';
import '../data/wellness_repository.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayKey = IdFormatters.dateKey(DateTime.now());
    final target = ref.watch(latestTargetProvider).valueOrNull;
    final profile = ref.watch(activeProfileProvider).valueOrNull;
    final hydrationAsync = ref.watch(dailyHydrationProvider(todayKey));
    final sleepAsync = ref.watch(recentSleepLogsProvider);
    final bodyAsync = ref.watch(bodyMeasurementsProvider);
    final strengthAsync = ref.watch(strengthProgressProvider);
    final skipStatsAsync = ref.watch(weeklySkipStatsProvider);

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Progres'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Hidrasi'),
              Tab(text: 'Tidur'),
              Tab(text: 'Progres Tubuh'),
              Tab(text: 'Kekuatan'),
              Tab(text: 'Mikronutrien'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildHydrationTab(
              context,
              ref,
              todayKey,
              target?.hydrationMl ?? 2000,
              hydrationAsync,
            ),
            _buildSleepTab(context, ref, todayKey, sleepAsync),
            _buildBodyTab(
                context, ref, todayKey, profile, bodyAsync, skipStatsAsync),
            _buildStrengthTab(ref, strengthAsync),
            _buildMicronutrientTab(profile?.biologicalSex == 'female'),
          ],
        ),
      ),
    );
  }

  Widget _buildHydrationTab(
    BuildContext context,
    WidgetRef ref,
    String todayKey,
    int targetMl,
    AsyncValue<List<HydrationLog>> hydrationAsync,
  ) {
    final safeTarget = targetMl > 0 ? targetMl : 2000;
    return hydrationAsync.when(
      loading: () => const LoadingStateView(),
      error: (e, _) => ErrorStateView(
        message: 'Gagal memuat hidrasi: $e',
        onRetry: () => ref.invalidate(dailyHydrationProvider(todayKey)),
      ),
      data: (logs) {
        final total = logs.fold<int>(0, (s, l) => s + l.amountMl);
        final ratio = (total / safeTarget).clamp(0.0, 1.0);
        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hidrasi ${IdFormatters.integer(total)} / ${IdFormatters.integer(safeTarget)} ml',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    HydrationGlassesRow(
                      currentMl: total,
                      targetMl: safeTarget,
                    ),
                    const SizedBox(height: 10),
                    AppProgressBar(
                      label: 'Target harian',
                      valueLabel: '${(ratio * 100).round()}%',
                      ratio: ratio,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () => ref
                              .read(wellnessRepositoryProvider)
                              .addHydration(todayKey, 150),
                          child: const Text('+150 ml'),
                        ),
                        OutlinedButton(
                          onPressed: () => ref
                              .read(wellnessRepositoryProvider)
                              .addHydration(todayKey, 250),
                          child: const Text('+250 ml'),
                        ),
                        OutlinedButton(
                          onPressed: () => ref
                              .read(wellnessRepositoryProvider)
                              .addHydration(todayKey, 500),
                          child: const Text('+500 ml'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Riwayat Hari Ini',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            if (logs.isEmpty)
              const EmptyStateView(
                icon: Icons.water_drop_outlined,
                title: 'Belum ada catatan minum',
                subtitle: 'Catat gelas atau botol air minum Anda hari ini.',
              )
            else
              ...logs.map((l) => ListTile(
                    leading: const Icon(Icons.water_drop_outlined,
                        color: AppTokens.info),
                    title: Text('${l.amountMl} ml'),
                    trailing: Text(IdFormatters.time(l.loggedAt)),
                  )),
          ],
        );
      },
    );
  }

  Widget _buildSleepTab(
    BuildContext context,
    WidgetRef ref,
    String todayKey,
    AsyncValue<List<SleepLog>> sleepAsync,
  ) {
    return sleepAsync.when(
      loading: () => const LoadingStateView(),
      error: (e, _) => ErrorStateView(
        message: 'Gagal memuat tidur: $e',
        onRetry: () => ref.invalidate(recentSleepLogsProvider),
      ),
      data: (logs) {
        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            FilledButton.icon(
              onPressed: () => _showAddSleepDialog(context, ref, todayKey),
              icon: const Icon(Icons.bedtime_outlined),
              label: const Text('Catat Tidur Terakhir'),
            ),
            const SizedBox(height: 12),
            if (logs.isEmpty)
              const EmptyStateView(
                icon: Icons.nightlight_outlined,
                title: 'Belum ada catatan tidur',
                subtitle:
                    'Tidur cukup (7–8 jam) mendukung pemulihan otot dan performa latihan.',
              )
            else
              ...logs.map((s) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppTokens.surface,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.dateKey,
                        style: const TextStyle(
                          fontSize: AppTokens.fsSmall,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SleepTimelineBar(
                        bedTime: IdFormatters.time(s.bedTime),
                        wakeTime: IdFormatters.time(s.wakeTime),
                        durationMinutes: s.durationMinutes,
                        quality: s.qualityScore,
                      ),
                    ],
                  ),
                );
              }),
          ],
        );
      },
    );
  }

  Widget _buildBodyTab(
    BuildContext context,
    WidgetRef ref,
    String todayKey,
    UserProfile? profile,
    AsyncValue<List<BodyMeasurement>> bodyAsync,
    AsyncValue<Map<String, int>> skipStatsAsync,
  ) {
    return bodyAsync.when(
      loading: () => const LoadingStateView(),
      error: (e, _) => ErrorStateView(
        message: 'Gagal memuat progres tubuh: $e',
        onRetry: () => ref.invalidate(bodyMeasurementsProvider),
      ),
      data: (items) {
        if (items.isEmpty) {
          return EmptyStateView(
            icon: Icons.straighten,
            title: 'Belum ada data, catat ukuran pertama',
            subtitle:
                'Semua ukuran (berat, tinggi, pinggang, dada, lengan, paha, dan foto lokal) bersifat opsional.',
            action: FilledButton.icon(
              onPressed: () =>
                  _showBodyMeasurementDialog(context, ref, todayKey),
              icon: const Icon(Icons.add),
              label: const Text('Catat Ukuran Pertama'),
            ),
          );
        }

        final weights = items
            .where((e) => e.weightKgX10 != null && e.weightKgX10! > 0)
            .toList();
        final avg = WellnessRepository.computeMovingAverageWeightKg(items);
        final latest = items.last;
        final latestW =
            latest.weightKgX10 != null ? latest.weightKgX10! / 10.0 : null;
        final latestH = latest.heightCmX10 != null
            ? latest.heightCmX10! / 10.0
            : (profile?.heightCmX10 != null
                ? profile!.heightCmX10! / 10.0
                : null);
        final bmi = WellnessRepository.computeSafeBmi(latestW, latestH);

        double minY = 0;
        double maxY = 100;
        if (weights.length >= 2) {
          final vals = weights.map((e) => e.weightKgX10! / 10.0).toList();
          final lo = vals.reduce(math.min);
          final hi = vals.reduce(math.max);
          if ((hi - lo).abs() < 0.5) {
            minY = math.max(0, lo - 2.0);
            maxY = hi + 2.0;
          } else {
            minY = math.max(0, lo - 1.0);
            maxY = hi + 1.0;
          }
        }

        return ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            FilledButton.icon(
              onPressed: () =>
                  _showBodyMeasurementDialog(context, ref, todayKey),
              icon: const Icon(Icons.straighten),
              label: const Text('Catat Pengukuran Tubuh'),
            ),
            const SizedBox(height: 10),
            const Card(
              color: AppTokens.infoBg,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Text(
                  'Tren dievaluasi menggunakan rata-rata bergerak (minimal 2 pengukuran), bukan dari satu kali timbangan. Timbangan biasa tidak mengukur massa otot secara langsung.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
            if (bmi != null) ...[
              const SizedBox(height: 8),
              Text('BMI Skrining Terbaru: $bmi kg/m²',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
            if (weights.length == 1) ...[
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Pengukuran tunggal: ${(weights.first.weightKgX10! / 10.0).toStringAsFixed(1)} kg. Tambahkan minimal 1 pengukuran lagi untuk melihat grafik tren.',
                  ),
                ),
              ),
            ] else if (weights.length >= 2) ...[
              const SizedBox(height: 12),
              Builder(builder: (_) {
                final vals = weights.map((e) => e.weightKgX10! / 10.0).toList();
                final hi = vals.reduce(math.max);
                final lo = vals.reduce(math.min);
                final mean = vals.reduce((a, b) => a + b) / vals.length;
                final latestVal = vals.last;
                final delta = avg != null ? latestVal - avg : 0.0;
                final deltaSign = delta >= 0 ? '+' : '';
                final shown = weights.length > 7
                    ? weights.sublist(weights.length - 7)
                    : weights;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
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
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '${latestVal.toStringAsFixed(1)} kg',
                                style: const TextStyle(
                                  fontSize: AppTokens.fsKpi,
                                  fontWeight: FontWeight.w600,
                                  color: AppTokens.textPrimary,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                ),
                              ),
                              if (avg != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '$deltaSign${delta.toStringAsFixed(1)} kg vs avg',
                                  style: const TextStyle(
                                    fontSize: AppTokens.fsSmall,
                                    color: AppTokens.textSecondary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (avg != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Rata-rata bergerak (3 terakhir): ${avg.toStringAsFixed(1)} kg',
                              style: const TextStyle(
                                fontSize: AppTokens.fsSmall,
                                color: AppTokens.textSecondary,
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          Semantics(
                            label:
                                'Grafik batang berat badan. Terbaru ${latestVal.toStringAsFixed(1)} kg, tertinggi ${hi.toStringAsFixed(1)} kg, terendah ${lo.toStringAsFixed(1)} kg.',
                            child: SizedBox(
                              height: 170,
                              child: BarChart(
                                BarChartData(
                                  minY: minY,
                                  maxY: maxY,
                                  gridData: FlGridData(
                                    show: true,
                                    drawVerticalLine: false,
                                    horizontalInterval:
                                        ((maxY - minY) / 4).clamp(1.0, 20.0),
                                    getDrawingHorizontalLine: (_) =>
                                        const FlLine(
                                      color: AppTokens.gridLine,
                                      strokeWidth: 1,
                                    ),
                                  ),
                                  borderData: FlBorderData(show: false),
                                  titlesData: FlTitlesData(
                                    topTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    rightTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    leftTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        reservedSize: 38,
                                        getTitlesWidget: (v, _) => Text(
                                          v.toStringAsFixed(0),
                                          style: const TextStyle(
                                            fontSize: AppTokens.fsMin,
                                            color: AppTokens.textFaint,
                                            fontFeatures: [
                                              FontFeature.tabularFigures()
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (v, _) {
                                          final idx = v.toInt();
                                          if (idx < 0 || idx >= shown.length) {
                                            return const SizedBox.shrink();
                                          }
                                          final dk = shown[idx].dateKey;
                                          final short = dk.length >= 10
                                              ? dk.substring(5)
                                              : dk;
                                          return Padding(
                                            padding:
                                                const EdgeInsets.only(top: 6),
                                            child: Text(
                                              short,
                                              style: const TextStyle(
                                                fontSize: AppTokens.fsMin,
                                                color: AppTokens.textFaint,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  barGroups: [
                                    for (int i = 0; i < shown.length; i++)
                                      BarChartGroupData(
                                        x: i,
                                        barRods: [
                                          BarChartRodData(
                                            toY: shown[i].weightKgX10! / 10.0,
                                            width: 18,
                                            color: i == shown.length - 1
                                                ? AppTokens.dataHue
                                                : AppTokens.controlBorder,
                                            borderRadius:
                                                const BorderRadius.vertical(
                                              top: Radius.circular(6),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    // Ringkasan Tertinggi | Terendah | Rata-rata (1 kontainer terbagi 1 dp)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTokens.spaceMd,
                        horizontal: AppTokens.spaceLg,
                      ),
                      decoration: BoxDecoration(
                        color: AppTokens.surface,
                        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                        border: Border.all(color: AppTokens.border),
                      ),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Tertinggi',
                                      style: TextStyle(
                                          fontSize: AppTokens.fsMin,
                                          color: AppTokens.textFaint)),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${hi.toStringAsFixed(1)} kg',
                                    style: const TextStyle(
                                      fontSize: AppTokens.fsSection,
                                      fontWeight: FontWeight.w600,
                                      color: AppTokens.textPrimary,
                                      fontFeatures: [
                                        FontFeature.tabularFigures()
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const VerticalDivider(
                                width: 20, color: AppTokens.rule),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Terendah',
                                      style: TextStyle(
                                          fontSize: AppTokens.fsMin,
                                          color: AppTokens.textFaint)),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${lo.toStringAsFixed(1)} kg',
                                    style: const TextStyle(
                                      fontSize: AppTokens.fsSection,
                                      fontWeight: FontWeight.w600,
                                      color: AppTokens.textPrimary,
                                      fontFeatures: [
                                        FontFeature.tabularFigures()
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const VerticalDivider(
                                width: 20, color: AppTokens.rule),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Rata-rata',
                                      style: TextStyle(
                                          fontSize: AppTokens.fsMin,
                                          color: AppTokens.textFaint)),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${mean.toStringAsFixed(1)} kg',
                                    style: const TextStyle(
                                      fontSize: AppTokens.fsSection,
                                      fontWeight: FontWeight.w600,
                                      color: AppTokens.textPrimary,
                                      fontFeatures: [
                                        FontFeature.tabularFigures()
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
            const SizedBox(height: 12),
            if (skipStatsAsync.valueOrNull != null &&
                skipStatsAsync.valueOrNull!.isNotEmpty) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Alasan lewati (7 hari terakhir)',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: AppTokens.fsBody),
                      ),
                      const SizedBox(height: 8),
                      ...skipStatsAsync.valueOrNull!.entries.map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    child: Text(e.key,
                                        style: const TextStyle(
                                            fontSize: AppTokens.fsSmall))),
                                Text('${e.value}x',
                                    style: const TextStyle(
                                        fontSize: AppTokens.fsSmall,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            ...items.reversed.map((m) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: !kIsWeb &&
                            m.photoPath != null &&
                            File(m.photoPath!).existsSync()
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.file(
                              File(m.photoPath!),
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Icon(Icons.straighten_outlined),
                    title: Text(
                      '${m.dateKey} • Berat: ${m.weightKgX10 != null ? '${m.weightKgX10! / 10} kg' : '-'}'
                      '${m.heightCmX10 != null ? ' • Tinggi: ${m.heightCmX10! / 10} cm' : ''}',
                    ),
                    subtitle: Text(
                      'Pinggang: ${m.waistCmX10 != null ? '${m.waistCmX10! / 10} cm' : '-'} • '
                      'Dada: ${m.chestCmX10 != null ? '${m.chestCmX10! / 10} cm' : '-'} • '
                      'Lengan: ${m.armCmX10 != null ? '${m.armCmX10! / 10} cm' : '-'} • '
                      'Paha: ${m.thighCmX10 != null ? '${m.thighCmX10! / 10} cm' : '-'}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (v) {
                        if (v == 'edit') {
                          _showBodyMeasurementDialog(context, ref, m.dateKey,
                              existing: m);
                        } else if (v == 'delete') {
                          _confirmDeleteBody(context, ref, m);
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'edit', child: Text('Ubah')),
                        PopupMenuItem(value: 'delete', child: Text('Hapus')),
                      ],
                    ),
                  ),
                )),
          ],
        );
      },
    );
  }

  Widget _buildStrengthTab(
    WidgetRef ref,
    AsyncValue<List<StrengthProgressSummary>> strengthAsync,
  ) {
    return strengthAsync.when(
      loading: () => const LoadingStateView(),
      error: (e, _) => ErrorStateView(
        message: 'Gagal memuat kekuatan latihan: $e',
        onRetry: () => ref.invalidate(strengthProgressProvider),
      ),
      data: (list) {
        if (list.isEmpty) {
          return const EmptyStateView(
            icon: Icons.fitness_center,
            title: 'Belum ada data kekuatan latihan',
            subtitle:
                'Selesaikan set pada tab Latihan untuk melacak beban & repetisi terbaik Anda.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final item = list[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading:
                    const Icon(Icons.trending_up, color: AppTokens.primary),
                title: Text(item.exerciseName,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(
                    'Total set selesai: ${item.completedSetsCount} • Repetisi terbaik: ${item.bestReps}'),
                trailing: Text(
                  item.bestWeightKgX10 > 0
                      ? '${item.bestWeightKgX10 / 10} kg'
                      : 'Bodyweight',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTokens.primaryDark),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMicronutrientTab(bool isFemale) {
    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        const Card(
          color: AppTokens.warningBg,
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Referensi mikronutrien berdasarkan AKG dewasa. Tidak ada klaim defisiensi medis dari data harian; nilai pangan yang tidak diketahui ditandai terpisah.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...WellnessRepository.micronutrientRefs.map((refItem) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(refItem.name,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('Sumber: ${refItem.source}'),
                trailing: Text(
                  '${isFemale ? refItem.femaleTarget : refItem.maleTarget} ${refItem.unit}/hr',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: AppTokens.primary),
                ),
              ),
            )),
      ],
    );
  }

  void _showAddSleepDialog(
      BuildContext context, WidgetRef ref, String dateKey) {
    int quality = 4;
    int hours = 7;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Catat Tidur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                value: hours,
                decoration:
                    const InputDecoration(labelText: 'Perkiraan durasi (jam)'),
                items: [4, 5, 6, 7, 8, 9, 10]
                    .map((h) =>
                        DropdownMenuItem(value: h, child: Text('$h jam')))
                    .toList(),
                onChanged: (v) => setModalState(() => hours = v ?? 7),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<int>(
                value: quality,
                decoration:
                    const InputDecoration(labelText: 'Kualitas tidur (1–5)'),
                items: [1, 2, 3, 4, 5]
                    .map((q) =>
                        DropdownMenuItem(value: q, child: Text('$q / 5')))
                    .toList(),
                onChanged: (v) => setModalState(() => quality = v ?? 4),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                final wake = DateTime.now();
                final bed = wake.subtract(Duration(hours: hours));
                await ref.read(wellnessRepositoryProvider).addSleepLog(
                      dateKey: dateKey,
                      bedTime: bed,
                      wakeTime: wake,
                      qualityScore: quality,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showBodyMeasurementDialog(
    BuildContext context,
    WidgetRef ref,
    String initialDateKey, {
    BodyMeasurement? existing,
  }) {
    String selectedDateKey = existing?.dateKey ?? initialDateKey;
    final wCtrl = TextEditingController(
        text: existing?.weightKgX10 != null
            ? '${existing!.weightKgX10! / 10}'
            : '');
    final hCtrl = TextEditingController(
        text: existing?.heightCmX10 != null
            ? '${existing!.heightCmX10! / 10}'
            : '');
    final waistCtrl = TextEditingController(
        text: existing?.waistCmX10 != null
            ? '${existing!.waistCmX10! / 10}'
            : '');
    final chestCtrl = TextEditingController(
        text: existing?.chestCmX10 != null
            ? '${existing!.chestCmX10! / 10}'
            : '');
    final armCtrl = TextEditingController(
        text: existing?.armCmX10 != null ? '${existing!.armCmX10! / 10}' : '');
    final thighCtrl = TextEditingController(
        text: existing?.thighCmX10 != null
            ? '${existing!.thighCmX10! / 10}'
            : '');
    String? photoPath = existing?.photoPath;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(existing == null
              ? 'Catat Pengukuran Tubuh'
              : 'Ubah Pengukuran Tubuh'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tanggal: $selectedDateKey'),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: DateTime.tryParse(selectedDateKey) ??
                              DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 1)),
                        );
                        if (picked != null) {
                          setModalState(() =>
                              selectedDateKey = IdFormatters.dateKey(picked));
                        }
                      },
                      child: const Text('Pilih Tanggal'),
                    ),
                  ],
                ),
                TextField(
                  controller: wCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Berat badan (kg, opsional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: hCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Tinggi badan (cm, opsional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: waistCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Lingkar pinggang (cm, opsional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: chestCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Lingkar dada (cm, opsional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: armCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Lingkar lengan (cm, opsional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: thighCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'Lingkar paha (cm, opsional)'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: kIsWeb
                          ? () {
                              ScaffoldMessenger.of(ctx).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Foto lokal hanya tersedia di perangkat Android.',
                                  ),
                                ),
                              );
                            }
                          : () async {
                              final picker = ImagePicker();
                              final xfile = await picker.pickImage(
                                  source: ImageSource.gallery,
                                  imageQuality: 80);
                              if (xfile != null) {
                                final appDir =
                                    await getApplicationDocumentsDirectory();
                                final dest = p.join(
                                  appDir.path,
                                  'body_${DateTime.now().millisecondsSinceEpoch}${p.extension(xfile.path)}',
                                );
                                await File(xfile.path).copy(dest);
                                setModalState(() => photoPath = dest);
                              }
                            },
                      icon: const Icon(Icons.photo_outlined),
                      label: Text(photoPath == null
                          ? 'Foto Lokal (Opsional)'
                          : 'Ganti Foto'),
                    ),
                    if (photoPath != null)
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => setModalState(() => photoPath = null),
                      ),
                  ],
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
                double? parseD(String s) =>
                    double.tryParse(s.trim().replaceAll(',', '.'));
                final w = parseD(wCtrl.text);
                final h = parseD(hCtrl.text);
                final wa = parseD(waistCtrl.text);
                final ch = parseD(chestCtrl.text);
                final ar = parseD(armCtrl.text);
                final th = parseD(thighCtrl.text);

                if (w == null &&
                    h == null &&
                    wa == null &&
                    ch == null &&
                    ar == null &&
                    th == null &&
                    photoPath == null) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Isi minimal satu ukuran atau pilih foto.')),
                  );
                  return;
                }

                final repo = ref.read(wellnessRepositoryProvider);
                if (existing == null) {
                  await repo.addBodyMeasurement(
                    dateKey: selectedDateKey,
                    weightKg: w,
                    heightCm: h,
                    waistCm: wa,
                    chestCm: ch,
                    armCm: ar,
                    thighCm: th,
                    photoPath: photoPath,
                  );
                } else {
                  await repo.updateBodyMeasurement(
                    id: existing.id,
                    dateKey: selectedDateKey,
                    weightKg: w,
                    heightCm: h,
                    waistCm: wa,
                    chestCm: ch,
                    armCm: ar,
                    thighCm: th,
                    photoPath: photoPath,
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

  void _confirmDeleteBody(
      BuildContext context, WidgetRef ref, BodyMeasurement m) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Pengukuran?'),
        content: Text('Hapus catatan pengukuran tanggal ${m.dateKey}?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTokens.danger),
            onPressed: () async {
              await ref
                  .read(wellnessRepositoryProvider)
                  .deleteBodyMeasurement(m);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
