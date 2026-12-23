import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

/// Progres bar datar (4-24 dp) berlabel kedua ujung, tanpa stub saat nol.
class AppProgressBar extends StatelessWidget {
  final String label;
  final String valueLabel;
  final double ratio;
  final Color? color;
  final double height;
  final String? semanticLabel;

  const AppProgressBar({
    super.key,
    required this.label,
    required this.valueLabel,
    required this.ratio,
    this.color,
    this.height = 8,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final clamped =
        ratio.isNaN || ratio.isInfinite ? 0.0 : ratio.clamp(0.0, 1.0);
    final disableAnim = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final fillColor = color ?? AppTokens.dataHue;

    return Semantics(
      label: semanticLabel ?? '$label $valueLabel',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: AppTokens.fsSmall,
                    color: AppTokens.textSecondary,
                  ),
                ),
              ),
              Text(
                valueLabel,
                style: const TextStyle(
                  fontSize: AppTokens.fsSmall,
                  fontWeight: FontWeight.w500,
                  color: AppTokens.textPrimary,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LayoutBuilder(
            builder: (context, constraints) {
              final maxW = constraints.maxWidth;
              final fillW =
                  clamped <= 0 ? 0.0 : (maxW * clamped).clamp(0.0, maxW);
              return Container(
                height: height,
                width: maxW,
                decoration: BoxDecoration(
                  color: AppTokens.rule,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: disableAnim
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  height: height,
                  width: fillW,
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(height / 2),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Bagian dari cincin progres 3-5 segmen.
class RingSegment {
  final String label;
  final double ratio;
  final Color color;

  const RingSegment({
    required this.label,
    required this.ratio,
    required this.color,
  });
}

/// Cincin progres tipis (4 dp) untuk 3-5 bagian tanpa label di irisan.
class AppRing extends StatelessWidget {
  final List<RingSegment> segments;
  final String centerValue;
  final String centerLabel;
  final double size;
  final double strokeWidth;
  final String semanticLabel;

  const AppRing({
    super.key,
    required this.segments,
    required this.centerValue,
    required this.centerLabel,
    required this.semanticLabel,
    this.size = 104,
    this.strokeWidth = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(size, size),
              painter: _RingPainter(
                segments: segments,
                strokeWidth: strokeWidth,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    centerValue,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.textPrimary,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Text(
                  centerLabel,
                  style: const TextStyle(
                    fontSize: AppTokens.fsMin,
                    color: AppTokens.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final List<RingSegment> segments;
  final double strokeWidth;

  _RingPainter({required this.segments, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inset = strokeWidth / 2;
    final arcRect = rect.deflate(inset);
    final count = segments.isEmpty ? 1 : segments.length;
    const gapRad = 0.14;
    final slotSweep = (math.pi * 2) / count - gapRad;

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = AppTokens.rule;

    for (var i = 0; i < count; i++) {
      final start = -math.pi / 2 + i * ((math.pi * 2) / count) + gapRad / 2;
      canvas.drawArc(arcRect, start, slotSweep, false, trackPaint);

      if (i < segments.length) {
        final r = segments[i].ratio.isNaN || segments[i].ratio.isInfinite
            ? 0.0
            : segments[i].ratio.clamp(0.0, 1.0);
        if (r > 0) {
          final fillPaint = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth
            ..strokeCap = StrokeCap.round
            ..color = segments[i].color;
          canvas.drawArc(arcRect, start, slotSweep * r, false, fillPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.segments != segments ||
      oldDelegate.strokeWidth != strokeWidth;
}

/// Bar bertumpuk 3 bagian (Protein / Karbo / Lemak) dengan angka gram nyata.
class MacroStackedBar extends StatelessWidget {
  final int proteinG;
  final int carbsG;
  final int fatG;

  const MacroStackedBar({
    super.key,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
  });

  @override
  Widget build(BuildContext context) {
    final total = (proteinG + carbsG + fatG);
    final pRatio = total <= 0 ? 0.33 : proteinG / total;
    final cRatio = total <= 0 ? 0.34 : carbsG / total;
    final fRatio = total <= 0 ? 0.33 : fatG / total;

    return Semantics(
      label:
          'Komposisi makro: Protein $proteinG gram, Karbo $carbsG gram, Lemak $fatG gram',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            child: SizedBox(
              height: 10,
              child: total <= 0
                  ? Container(color: AppTokens.rule)
                  : Row(
                      children: [
                        if (proteinG > 0)
                          Expanded(
                            flex: (pRatio * 1000).round().clamp(1, 1000),
                            child: Container(color: AppTokens.dataHue),
                          ),
                        if (carbsG > 0)
                          Expanded(
                            flex: (cRatio * 1000).round().clamp(1, 1000),
                            child: Container(color: AppTokens.textPrimary),
                          ),
                        if (fatG > 0)
                          Expanded(
                            flex: (fRatio * 1000).round().clamp(1, 1000),
                            child: Container(color: AppTokens.controlBorder),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              _LegendDot(
                color: AppTokens.dataHue,
                label: 'Protein',
                value: '$proteinG g',
              ),
              _LegendDot(
                color: AppTokens.textPrimary,
                label: 'Karbo',
                value: '$carbsG g',
              ),
              _LegendDot(
                color: AppTokens.controlBorder,
                label: 'Lemak',
                value: '$fatG g',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _LegendDot({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$label ',
          style: const TextStyle(
            fontSize: AppTokens.fsSmall,
            color: AppTokens.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppTokens.fsSmall,
            fontWeight: FontWeight.w500,
            color: AppTokens.textPrimary,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

/// Diagram piring seimbang (CustomPainter) untuk mode tanpa kalori atau ringkasan porsi.
class BalancedPlateDiagram extends StatelessWidget {
  final int proteinG;
  final int carbsG;
  final int veggiesG;
  final int fruitG;
  final double size;

  const BalancedPlateDiagram({
    super.key,
    required this.proteinG,
    required this.carbsG,
    required this.veggiesG,
    required this.fruitG,
    this.size = 112,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Diagram piring seimbang: Protein $proteinG gram, Karbo $carbsG gram, Sayur $veggiesG gram, Buah $fruitG gram',
      child: Row(
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _PlatePainter(),
          ),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _PlateRow(
                    color: AppTokens.dataHue,
                    label: 'Protein',
                    value: proteinG > 0 ? '$proteinG g' : '-'),
                const SizedBox(height: 6),
                _PlateRow(
                    color: AppTokens.textPrimary,
                    label: 'Karbo',
                    value: carbsG > 0 ? '$carbsG g' : '-'),
                const SizedBox(height: 6),
                _PlateRow(
                    color: AppTokens.positive,
                    label: 'Sayur',
                    value: veggiesG > 0 ? '$veggiesG g' : '-'),
                const SizedBox(height: 6),
                _PlateRow(
                    color: AppTokens.controlBorder,
                    label: 'Buah',
                    value: fruitG > 0 ? '$fruitG g' : '-'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlateRow extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _PlateRow({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: AppTokens.fsSmall,
              color: AppTokens.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppTokens.fsSmall,
            fontWeight: FontWeight.w500,
            color: AppTokens.textPrimary,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _PlatePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = AppTokens.border;
    canvas.drawCircle(center, radius + 3, ring);

    // 4 kuadran datar: Sayur (1/3), Protein (1/4), Karbo (1/4), Buah (1/6)
    final slices = <(double, Color)>[
      (math.pi * 2 * 0.25, AppTokens.dataHue.withAlpha(200)), // Protein
      (math.pi * 2 * 0.25, AppTokens.textPrimary.withAlpha(180)), // Karbo
      (math.pi * 2 * 0.34, AppTokens.positive.withAlpha(160)), // Sayur
      (math.pi * 2 * 0.16, AppTokens.controlBorder), // Buah
    ];

    var start = -math.pi / 2;
    for (final (sweep, color) in slices) {
      final p = Paint()
        ..style = PaintingStyle.fill
        ..color = color;
      canvas.drawArc(rect, start, sweep, true, p);
      final sep = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = AppTokens.surface;
      canvas.drawArc(rect, start, sweep, true, sep);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Deretan gelas hidrasi (8-10 gelas @250 ml) yang terisi sesuai ml tercatat.
class HydrationGlassesRow extends StatelessWidget {
  final int currentMl;
  final int targetMl;
  final int maxGlasses;

  const HydrationGlassesRow({
    super.key,
    required this.currentMl,
    required this.targetMl,
    this.maxGlasses = 8,
  });

  @override
  Widget build(BuildContext context) {
    final glassMl = targetMl <= 0 ? 250 : (targetMl / maxGlasses).round();
    final safeGlassMl = glassMl < 150 ? 250 : glassMl;
    final filledCount = (currentMl / safeGlassMl).floor().clamp(0, maxGlasses);
    final partial = ((currentMl % safeGlassMl) / safeGlassMl).clamp(0.0, 1.0);

    return Semantics(
      label:
          'Hidrasi $currentMl dari $targetMl mililiter, $filledCount dari $maxGlasses gelas terisi',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(maxGlasses, (i) {
          final fill =
              i < filledCount ? 1.0 : (i == filledCount ? partial : 0.0);
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                height: 28,
                decoration: BoxDecoration(
                  color: AppTokens.ground,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(
                    color: fill > 0 ? AppTokens.dataHue : AppTokens.border,
                  ),
                ),
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  heightFactor: fill,
                  widthFactor: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTokens.dataHue,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Bar jalur tidur (jam tidur -> bangun) + 5 titik kualitas tidur.
class SleepTimelineBar extends StatelessWidget {
  final String bedTime;
  final String wakeTime;
  final int durationMinutes;
  final int quality; // 1..5

  const SleepTimelineBar({
    super.key,
    required this.bedTime,
    required this.wakeTime,
    required this.durationMinutes,
    required this.quality,
  });

  @override
  Widget build(BuildContext context) {
    final hours = durationMinutes ~/ 60;
    final mins = durationMinutes % 60;
    final ratio = (durationMinutes / 480.0).clamp(0.0, 1.0);

    return Semantics(
      label:
          'Tidur dari $bedTime sampai $wakeTime, durasi $hours jam $mins menit, kualitas $quality dari 5',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppProgressBar(
            label: '$bedTime → $wakeTime',
            valueLabel: '${hours}j ${mins}m',
            ratio: ratio,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                'Kualitas',
                style: TextStyle(
                  fontSize: AppTokens.fsSmall,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              for (int i = 1; i <= 5; i++) ...[
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= quality ? AppTokens.dataHue : AppTokens.rule,
                  ),
                ),
                if (i < 5) const SizedBox(width: 4),
              ],
              const Spacer(),
              Text(
                '$quality/5',
                style: const TextStyle(
                  fontSize: AppTokens.fsSmall,
                  fontWeight: FontWeight.w500,
                  color: AppTokens.textPrimary,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 7 batang konsistensi mingguan datar (Sen-Min), hari ini memakai aksen dataHue.
class WeeklyConsistencyBars extends StatelessWidget {
  final List<double> ratios; // panjang 7 (0.0..1.0)
  final List<String> labels;
  final int todayIndex;

  const WeeklyConsistencyBars({
    super.key,
    required this.ratios,
    this.labels = const ['S', 'S', 'R', 'K', 'J', 'S', 'M'],
    this.todayIndex = 6,
  });

  @override
  Widget build(BuildContext context) {
    final safeRatios =
        ratios.length == 7 ? ratios : List<double>.filled(7, 0.0);
    final activeDays = safeRatios.where((r) => r > 0).length;

    return Semantics(
      label: 'Konsistensi 7 hari: $activeDays dari 7 hari aktif',
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (i) {
          final r = safeRatios[i].clamp(0.0, 1.0);
          final isToday = i == todayIndex;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    height: 42,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: r <= 0 ? 4 : (42 * r).clamp(6.0, 42.0),
                        decoration: BoxDecoration(
                          color: r <= 0
                              ? AppTokens.rule
                              : (isToday
                                  ? AppTokens.dataHue
                                  : AppTokens.textPrimary),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: AppTokens.fsMin,
                      fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
                      color: isToday
                          ? AppTokens.textPrimary
                          : AppTokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Peta otot fungsional interaktif (CustomPainter sederhana, isian datar satu hue).
/// Menunjukkan otot dalam pemulihan 48 jam / terpilih & berfungsi sebagai filter latihan.
class MuscleMapFilter extends StatelessWidget {
  final Set<String> recoveringMuscles;
  final String? selectedMuscle;
  final ValueChanged<String?> onSelectMuscle;

  static const List<(String id, String label)> muscleList = [
    ('dada', 'Dada'),
    ('punggung', 'Punggung'),
    ('bahu', 'Bahu'),
    ('biseps', 'Biseps'),
    ('triseps', 'Triseps'),
    ('core', 'Core'),
    ('kuadrisep', 'Kuadrisep'),
    ('hamstring', 'Hamstring'),
    ('glute', 'Glute'),
    ('betis', 'Betis'),
  ];

  const MuscleMapFilter({
    super.key,
    required this.recoveringMuscles,
    required this.selectedMuscle,
    required this.onSelectMuscle,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Peta otot. ${recoveringMuscles.length} otot dalam pemulihan 48 jam.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 96,
                height: 120,
                child: CustomPaint(
                  painter: _BodySilhouettePainter(
                    activeMuscles: recoveringMuscles,
                    selectedMuscle: selectedMuscle,
                  ),
                ),
              ),
              const SizedBox(width: AppTokens.spaceMd),
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final (id, label) in muscleList)
                      InkWell(
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                        onTap: () =>
                            onSelectMuscle(selectedMuscle == id ? null : id),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: selectedMuscle == id
                                ? AppTokens.primary
                                : (recoveringMuscles.contains(id)
                                    ? AppTokens.dataHueTint
                                    : AppTokens.ground),
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                            border: Border.all(
                              color: selectedMuscle == id
                                  ? AppTokens.primary
                                  : (recoveringMuscles.contains(id)
                                      ? AppTokens.dataHue
                                      : AppTokens.border),
                            ),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: AppTokens.fsMin,
                              fontWeight: FontWeight.w500,
                              color: selectedMuscle == id
                                  ? AppTokens.surface
                                  : (recoveringMuscles.contains(id)
                                      ? AppTokens.dataHue
                                      : AppTokens.textPrimary),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                color: AppTokens.dataHue,
              ),
              const SizedBox(width: 4),
              const Text(
                'Recovery 48 jam',
                style: TextStyle(
                  fontSize: AppTokens.fsMin,
                  color: AppTokens.textSecondary,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 8,
                height: 8,
                color: AppTokens.primary,
              ),
              const SizedBox(width: 4),
              const Text(
                'Filter aktif',
                style: TextStyle(
                  fontSize: AppTokens.fsMin,
                  color: AppTokens.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BodySilhouettePainter extends CustomPainter {
  final Set<String> activeMuscles;
  final String? selectedMuscle;

  _BodySilhouettePainter({
    required this.activeMuscles,
    required this.selectedMuscle,
  });

  Color _fillFor(String id) {
    if (selectedMuscle == id) return AppTokens.primary;
    if (activeMuscles.contains(id)) return AppTokens.dataHue;
    return AppTokens.rule;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    Paint p(String id) => Paint()
      ..style = PaintingStyle.fill
      ..color = _fillFor(id);

    final headPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppTokens.controlBorder;

    // Kepala
    canvas.drawCircle(Offset(cx, 12), 8, headPaint);

    // Bahu
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, 27), width: 42, height: 8),
        const Radius.circular(4),
      ),
      p('bahu'),
    );

    // Dada & Punggung
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 14, 31, 28, 16),
        const Radius.circular(4),
      ),
      p('dada'),
    );

    // Lengan (Biseps / Triseps)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 24, 33, 8, 22),
        const Radius.circular(4),
      ),
      p('biseps'),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + 16, 33, 8, 22),
        const Radius.circular(4),
      ),
      p('triseps'),
    );

    // Core
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 12, 49, 24, 18),
        const Radius.circular(4),
      ),
      p('core'),
    );

    // Glute / Pinggul
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 14, 68, 28, 9),
        const Radius.circular(3),
      ),
      p('glute'),
    );

    // Kuadrisep (kaki kiri) & Hamstring (kaki kanan)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 13, 79, 11, 20),
        const Radius.circular(4),
      ),
      p('kuadrisep'),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + 2, 79, 11, 20),
        const Radius.circular(4),
      ),
      p('hamstring'),
    );

    // Betis
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 12, 101, 9, 16),
        const Radius.circular(4),
      ),
      p('betis'),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + 3, 101, 9, 16),
        const Radius.circular(4),
      ),
      p('betis'),
    );
  }

  @override
  bool shouldRepaint(covariant _BodySilhouettePainter oldDelegate) =>
      oldDelegate.activeMuscles != activeMuscles ||
      oldDelegate.selectedMuscle != selectedMuscle;
}
