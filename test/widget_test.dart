import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chad_routine/features/onboarding_profile/presentation/onboarding_screen.dart';

void main() {
  testWidgets(
      'Onboarding menampilkan pilihan kondisi tubuh netral dan input berat/tinggi opsional',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ingin menambah berat badan/massa otot'), findsOneWidget);
    expect(find.text('Merasa sudah sesuai'), findsOneWidget);
    expect(find.text('Ingin mengurangi lemak tubuh'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.text('Berat (kg, opsional)'), findsOneWidget);
    expect(find.text('Tinggi (cm, opsional)'), findsOneWidget);
  });
}
