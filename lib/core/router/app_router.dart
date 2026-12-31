import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/ai_assistant/presentation/ai_assistant_screen.dart';
import '../../features/dashboard/presentation/home_dashboard_screen.dart';
import '../../features/nutrition/presentation/meal_planner_screen.dart';
import '../../features/nutrition/presentation/nutrition_screen.dart';
import '../../features/nutrition/presentation/photo_calorie_screen.dart';
import '../../features/onboarding_profile/data/profile_repository.dart';
import '../../features/onboarding_profile/presentation/onboarding_screen.dart';
import '../../features/onboarding_profile/presentation/profile_screen.dart';
import '../../features/onboarding_profile/presentation/why_this_number_screen.dart';
import '../../features/routine/presentation/routine_screen.dart';
import '../../features/settings_backup/presentation/settings_screen.dart';
import '../../features/wellness/presentation/progress_screen.dart';
import '../../features/workout/presentation/media_attribution_screen.dart';
import '../../features/workout/presentation/sport_options_screen.dart';
import '../../features/workout/presentation/workout_screen.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final profileAsync = ref.watch(activeProfileProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      if (profileAsync.isLoading) return null;
      final hasProfile = profileAsync.valueOrNull != null;
      final onOnboarding = state.matchedLocation == '/onboarding';
      if (!hasProfile && !onOnboarding) return '/onboarding';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/why-this-number',
        builder: (_, __) => const WhyThisNumberScreen(),
      ),
      GoRoute(
        path: '/meal-planner',
        builder: (_, __) => const MealPlannerScreen(),
      ),
      GoRoute(
        path: '/media-attribution',
        builder: (_, __) => const MediaAttributionScreen(),
      ),
      GoRoute(
        path: '/photo-calorie',
        builder: (_, state) => PhotoCalorieScreen(
          dateKey: state.uri.queryParameters['dateKey'] ??
              DateTime.now().toIso8601String().substring(0, 10),
        ),
      ),
      GoRoute(
        path: '/sport-options',
        builder: (_, __) => const SportOptionsScreen(),
      ),
      GoRoute(
        path: '/ai-assistant',
        builder: (_, __) => const AiAssistantScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, __) => const ProfileScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/home', builder: (_, __) => const HomeDashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/routines', builder: (_, __) => const RoutineScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/nutrition',
                builder: (_, __) => const NutritionScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/workout', builder: (_, __) => const WorkoutScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/progress', builder: (_, __) => const ProgressScreen()),
          ]),
        ],
      ),
    ],
  );
});

class _AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const _AppShell({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTokens.ground,
          border: Border(top: BorderSide(color: AppTokens.border, width: 1)),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (idx) => navigationShell.goBranch(
            idx,
            initialLocation: idx == navigationShell.currentIndex,
          ),
          destinations: const [
            NavigationDestination(icon: Icon(AppIcons.navHome), label: 'Home'),
            NavigationDestination(
                icon: Icon(AppIcons.routine), label: 'Rutinitas'),
            NavigationDestination(
                icon: Icon(AppIcons.navNutrition), label: 'Nutrisi'),
            NavigationDestination(
                icon: Icon(AppIcons.navWorkout), label: 'Latihan'),
            NavigationDestination(
                icon: Icon(AppIcons.navProgress), label: 'Progres'),
          ],
        ),
      ),
    );
  }
}
