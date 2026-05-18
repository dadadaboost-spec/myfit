import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/today/today_screen.dart';
import '../features/nutrition/nutrition_screen.dart';
import '../features/nutrition/cooking_wizard_screen.dart';
import '../features/nutrition/recipe_detail_screen.dart';
import '../features/training/training_screen.dart';
import '../features/training/workout_day_screen.dart';
import '../features/progress/progress_screen.dart';
import '../features/profile/profile_screen.dart';

const _initialLocation = String.fromEnvironment('INIT_ROUTE', defaultValue: '/today');

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: _initialLocation,
    routes: [
      ShellRoute(
        builder: (context, state, child) => RootShell(child: child),
        routes: [
          GoRoute(path: '/today',     pageBuilder: (_, __) => const NoTransitionPage(child: TodayScreen())),
          GoRoute(path: '/nutrition', pageBuilder: (_, __) => const NoTransitionPage(child: NutritionScreen())),
          GoRoute(path: '/training',  pageBuilder: (_, __) => const NoTransitionPage(child: TrainingScreen())),
          GoRoute(path: '/progress',  pageBuilder: (_, __) => const NoTransitionPage(child: ProgressScreen())),
          GoRoute(path: '/profile',   pageBuilder: (_, __) => const NoTransitionPage(child: ProfileScreen())),
        ],
      ),
      GoRoute(
        path: '/cook/:blockId',
        builder: (_, state) => CookingWizardScreen(blockExternalId: state.pathParameters['blockId']!),
      ),
      GoRoute(
        path: '/workout/:dayNum',
        builder: (_, state) => WorkoutDayScreen(dayNum: int.parse(state.pathParameters['dayNum']!)),
      ),
      GoRoute(
        path: '/recipe/:id',
        builder: (_, state) => RecipeDetailScreen(externalId: state.pathParameters['id']!),
      ),
    ],
  );
});

class RootShell extends StatelessWidget {
  const RootShell({super.key, required this.child});
  final Widget child;

  static const _tabs = [
    (path: '/today',     icon: Icons.today_outlined,        label: 'Сегодня'),
    (path: '/nutrition', icon: Icons.restaurant_outlined,    label: 'Питание'),
    (path: '/training',  icon: Icons.fitness_center_outlined,label: 'Тренировки'),
    (path: '/progress',  icon: Icons.trending_up_outlined,   label: 'Прогресс'),
    (path: '/profile',   icon: Icons.person_outline,         label: 'Профиль'),
  ];

  int _indexFromLocation(String location) {
    final i = _tabs.indexWhere((t) => location.startsWith(t.path));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final current = _indexFromLocation(location);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: current,
        onDestinationSelected: (i) => context.go(_tabs[i].path),
        destinations: [
          for (final t in _tabs)
            NavigationDestination(icon: Icon(t.icon), label: t.label),
        ],
      ),
    );
  }
}
