import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/meditation/meditation_screen.dart';
import '../../features/coach/immersive_coach_screen.dart';
import '../../features/quest/quest_screen.dart';
import '../../features/shop/shop_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/auth/login_screen.dart';
import '../widgets/zenny_bottom_nav.dart';

abstract class AppRoutes {
  static const String home = '/';
  static const String meditation = '/meditation';
  static const String coach = '/coach';
  static const String quest = '/quest';
  static const String shop = '/shop';
  static const String profile = '/profile';
  static const String login = '/login';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) => ZennyScaffold(child: child),
      routes: [
        GoRoute(path: AppRoutes.home, pageBuilder: (c, s) => const NoTransitionPage(child: HomeScreen())),
        GoRoute(path: AppRoutes.meditation, pageBuilder: (c, s) => const NoTransitionPage(child: MeditationScreen())),
        GoRoute(path: AppRoutes.coach, pageBuilder: (c, s) => const NoTransitionPage(child: ImmersiveCoachScreen())),
        GoRoute(path: AppRoutes.quest, pageBuilder: (c, s) => const NoTransitionPage(child: QuestScreen())),
        GoRoute(path: AppRoutes.shop, pageBuilder: (c, s) => const NoTransitionPage(child: ShopScreen())),
        GoRoute(path: AppRoutes.profile, pageBuilder: (c, s) => const NoTransitionPage(child: ProfileScreen())),
      ],
    ),
    GoRoute(path: AppRoutes.login, builder: (c, s) => const LoginScreen()),
  ],
);

class ZennyScaffold extends StatelessWidget {
  final Widget child;
  const ZennyScaffold({super.key, required this.child});

  static int _locationToIndex(String loc) {
    if (loc.startsWith(AppRoutes.meditation)) return 1;
    if (loc.startsWith(AppRoutes.coach)) return 2;
    if (loc.startsWith(AppRoutes.shop)) return 3;
    if (loc.startsWith(AppRoutes.profile)) return 4;
    return 0;
  }

  static void _onTap(BuildContext context, int index) {
    switch (index) {
      case 1: context.go(AppRoutes.meditation);
      case 2: context.go(AppRoutes.coach);
      case 3: context.go(AppRoutes.shop);
      case 4: context.go(AppRoutes.profile);
      default: context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    return Scaffold(
      body: child,
      bottomNavigationBar: ZennyBottomNav(
        currentIndex: _locationToIndex(location),
        onTap: (i) => _onTap(context, i),
      ),
    );
  }
}
