import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/show_picker_screen.dart';
import '../../presentation/screens/onboarding/skill_level_screen.dart';
import '../../presentation/screens/onboarding/loading_screen.dart';
import '../../presentation/screens/feed/feed_screen.dart';
import '../../presentation/screens/word_hub/word_hub_screen.dart';
import '../../presentation/screens/vault/vault_screen.dart';
import '../../presentation/screens/feed/main_shell.dart';

class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding/shows',
        builder: (context, state) => const ShowPickerScreen(),
      ),
      GoRoute(
        path: '/onboarding/level',
        builder: (context, state) => const SkillLevelScreen(),
      ),
      GoRoute(
        path: '/onboarding/loading',
        builder: (context, state) => const LoadingScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/feed',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: FeedScreen(),
            ),
          ),
          GoRoute(
            path: '/vault',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: VaultScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/word-hub/:wordId',
        pageBuilder: (context, state) {
          final wordId = state.pathParameters['wordId']!;
          return MaterialPage(
            fullscreenDialog: true,
            child: WordHubScreen(wordId: wordId),
          );
        },
      ),
    ],
  );
}
