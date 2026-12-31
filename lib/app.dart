import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/nutrition/data/food_repository.dart';
import 'features/workout/data/workout_repository.dart';

class ChadRoutineApp extends ConsumerStatefulWidget {
  const ChadRoutineApp({super.key});

  @override
  ConsumerState<ChadRoutineApp> createState() => _ChadRoutineAppState();
}

class _ChadRoutineAppState extends ConsumerState<ChadRoutineApp> {
  @override
  void initState() {
    super.initState();
    // Seed offline database secara idempoten saat aplikasi dibuka
    Future.microtask(() async {
      await ref.read(foodSeedServiceProvider).ensureSeeded();
      await ref.read(exerciseSeedServiceProvider).ensureSeeded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'ChadRoutine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      routerConfig: router,
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
