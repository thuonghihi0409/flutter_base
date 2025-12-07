import 'package:demo/features/auth/presentation/screens/login_screen.dart';
import 'package:demo/features/auth/presentation/screens/password_recovery_screen.dart';
import 'package:demo/features/auth/presentation/screens/register_screen.dart';
import 'package:demo/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:demo/features/discover/presentation/screens/discover_screen.dart';
import 'package:demo/features/home/presentation/screens/home_screen.dart';
import 'package:demo/features/home/presentation/screens/main_shell.dart';
import 'package:demo/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:demo/features/profile/presentation/screens/profile_screen.dart';
import 'package:demo/features/splash_screen/presentation/splash_screen.dart';
import 'package:demo/widgets/custom_toast.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootKey = GlobalKey<NavigatorState>();

// Expose the navigator key for global navigation
GlobalKey<NavigatorState> get rootNavigatorKey => _rootKey;

final appRouter = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text('Error: ${state.error}'),
          const SizedBox(height: 8),
          Text('Path: ${state.uri.path}'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go('/splash'),
            child: const Text('Go to Splash'),
          ),
        ],
      ),
    ),
  ),
  routes: [
    GoRoute(path: '/', name: 'root', redirect: (context, state) => '/splash'),
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (_, __) => const SplashScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discover',
              name: 'discover',
              builder: (context, state) => const DiscoverScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/notifications',
              name: 'notifications',
              builder: (context, state) => const NotificationsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (_, __) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (_, __) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/password-recovery',
      name: 'password-recovery',
      builder: (_, __) => const PasswordRecoveryScreen(),
    ),
    GoRoute(
      path: '/reset-password',
      name: 'reset-password',
      builder: (context, state) {
        final email = state.uri.queryParameters['email'] ?? '';
        return ResetPasswordScreen(email: email);
      },
    ),
  ],
);

// Helper function to navigate to login screen
void navigateToLogin({String? message, bool showToast = true}) {
  final context = rootNavigatorKey.currentContext;
  if (context != null && context.mounted) {
    // Navigate to login first
    context.go('/login');

    // Show toast message if needed (after navigation to ensure overlay is available)
    if (showToast && message != null) {
      Future.delayed(const Duration(milliseconds: 100), () {
        final newContext = rootNavigatorKey.currentContext;
        if (newContext != null && newContext.mounted) {
          try {
            CustomToast.showWarning(newContext, message);
          } catch (e) {
            // Fallback: print to console if toast fails
            print('Toast: $message');
          }
        }
      });
    }
  }
}
