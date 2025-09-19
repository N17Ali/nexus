import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus/core/error/not_found_page.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_state.dart';
import 'package:nexus/features/auth/presentation/pages/login_page.dart';
import 'package:nexus/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:nexus/features/main/main_scaffold.dart';
import 'package:nexus/features/production/presentation/pages/production_page.dart';
import 'package:nexus/features/sites/presentation/pages/sites_page.dart';
import 'package:nexus/features/users/presentation/pages/users_page.dart';

class AppRouter {
  final AuthCubit authCubit;
  AppRouter(this.authCubit);

  late final GoRouter router = GoRouter(
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    errorBuilder: (context, state) => const NotFoundPage(),
    initialLocation: '/dashboard',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const DashboardPage(),
            ),
          ),
          GoRoute(
            path: '/sites',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const SitesPage(),
            ),
          ),
          GoRoute(
            path: '/production',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const ProductionPage(),
            ),
          ),
          GoRoute(
            path: '/users',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const UsersPage(),
            ),
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      final bool loggedIn = authCubit.state is AuthSuccess;
      final bool loggingIn = state.matchedLocation == '/login';

      if (!loggedIn) {
        return loggingIn ? null : '/login';
      }

      if (loggingIn) {
        return '/dashboard';
      }

      return null;
    },
  );
}

CustomTransitionPage<T> _buildPageWithFadeTransition<T>({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    transitionDuration: const Duration(milliseconds: 300),
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
