import 'package:chad_routine/core/theme/app_icons.dart';
import 'package:chad_routine/core/theme/app_theme.dart';
import 'package:chad_routine/core/theme/app_tokens.dart';
import 'package:chad_routine/core/widgets/app_visuals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'AppVisuals render tanpa overflow pada textScale 1.5, zero/empty aman & semantik hadir',
      (tester) async {
    String? tappedMuscle;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: MediaQuery(
          data: const MediaQueryData(
            textScaler: TextScaler.linear(1.5),
            disableAnimations: true,
          ),
          child: Scaffold(
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const AppRing(
                  centerValue: '0/5',
                  centerLabel: 'selesai',
                  semanticLabel: 'Rutinitas selesai 0 dari 5',
                  segments: [
                    RingSegment(
                      label: 'Kalori',
                      ratio: 0.0,
                      color: AppTokens.dataHue,
                    ),
                    RingSegment(
                      label: 'Protein',
                      ratio: 0.5,
                      color: AppTokens.textPrimary,
                    ),
                    RingSegment(
                      label: 'Air',
                      ratio: 1.0,
                      color: AppTokens.positive,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const AppProgressBar(
                  label: 'Protein',
                  valueLabel: '62 / 120 g',
                  ratio: 62 / 120,
                ),
                const SizedBox(height: 12),
                const MacroStackedBar(proteinG: 0, carbsG: 0, fatG: 0),
                const SizedBox(height: 12),
                const MacroStackedBar(proteinG: 120, carbsG: 200, fatG: 60),
                const SizedBox(height: 12),
                const BalancedPlateDiagram(
                  proteinG: 120,
                  carbsG: 200,
                  veggiesG: 150,
                  fruitG: 100,
                ),
                const SizedBox(height: 12),
                const HydrationGlassesRow(currentMl: 750, targetMl: 2000),
                const SizedBox(height: 12),
                const SleepTimelineBar(
                  bedTime: '22.30',
                  wakeTime: '06.00',
                  durationMinutes: 450,
                  quality: 4,
                ),
                const SizedBox(height: 12),
                const WeeklyConsistencyBars(
                  ratios: [1.0, 0.5, 0.0, 1.0, 0.8, 0.0, 0.6],
                ),
                const SizedBox(height: 12),
                MuscleMapFilter(
                  recoveringMuscles: const {'dada', 'bahu'},
                  selectedMuscle: null,
                  onSelectMuscle: (m) => tappedMuscle = m,
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(AppIcons.routine),
                    Icon(AppIcons.hydration),
                    Icon(AppIcons.sleep),
                    Icon(AppIcons.workout),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('0/5'), findsOneWidget);
    expect(find.text('Protein'), findsWidgets);
    expect(find.text('62 / 120 g'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Recovery 48 jam'), 200);
    expect(find.text('Recovery 48 jam'), findsOneWidget);

    await tester.tap(find.text('Dada'));
    await tester.pumpAndSettle();
    expect(tappedMuscle, 'dada');
  });
}
