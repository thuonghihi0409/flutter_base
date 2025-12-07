import 'package:demo/core/di/service_locator.dart';
import 'package:demo/core/services/token_manager.dart';
import 'package:demo/core/style/app_colors_extension.dart';
import 'package:demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isLoading = true;
  String? _navigationRoute;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Add a small delay for splash effect
    await Future.delayed(const Duration(seconds: 1));

    // Check authentication status
    final authStatus = await _checkAuthStatus();

    if (mounted) {
      setState(() {
        _isLoading = false;
        _navigationRoute = authStatus;
      });
    }
  }

  Future<String> _checkAuthStatus() async {
    try {
      final tokenManager = sl<TokenManager>();
      final accessToken = tokenManager.getAccessToken();
      final refreshToken = tokenManager.getRefreshToken();

      // No tokens found - need to login
      if (accessToken == null || refreshToken == null) {
        return '/login';
      }

      // Token is still valid - go to home
      if (tokenManager.isTokenValid()) {
        return '/home';
      }

      // Token expired but we have refresh token - try to refresh
      print('🔄 Access token expired, attempting refresh...');
      final authRepository = sl<AuthRepository>();
      final result = await authRepository.refreshToken(
        refreshToken: refreshToken,
      );

      return result.fold(
        (failure) {
          // Refresh failed - need to login
          print('❌ Refresh token failed: ${failure.message}');
          return '/login';
        },
        (_) {
          // Refresh successful - go to home
          print('✅ Token refreshed successfully');
          return '/home';
        },
      );
    } catch (e) {
      print('❌ Auth check error: $e');
      return '/login';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Navigate to appropriate screen based on auth status
    if (!_isLoading && _navigationRoute != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.go(_navigationRoute!);
        }
      });
    }

    return _buildSplashScreen();
  }

  Widget _buildSplashScreen() {
    return Builder(
      builder: (context) {
        final colors = context.appColors;
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(color: colors.background),
            child: const Center(child: CircularProgressIndicator()),
          ),
        );
      },
    );
  }
}
