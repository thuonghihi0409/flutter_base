import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Auth - Clean Architecture
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source_impl.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/data/services/auth_api_service.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_captcha_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/refresh_token_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/request_password_reset_usecase.dart';
import '../../features/auth/domain/usecases/resend_otp_usecase.dart';
import '../../features/auth/domain/usecases/reset_password_usecase.dart';
import '../../features/auth/domain/usecases/verify_otp_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
// Theme
import '../providers/theme_provider.dart';
// Routing
import '../routing/app_router.dart';
// Services
import '../services/http_service.dart';
import '../services/language_service.dart';
import '../services/theme_service.dart';
import '../services/token_manager.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // External dependencies
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true, error: true),
    );
    return dio;
  });

  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Services
  sl.registerLazySingleton<TokenManager>(
    () => TokenManager(prefs: sharedPreferences),
  );
  sl.registerLazySingleton<LanguageService>(() => LanguageService(prefs: sl()));

  // Theme services
  sl.registerLazySingleton<ThemeService>(() => ThemeService());
  sl.registerLazySingleton<ThemeProvider>(
    () => ThemeProvider(themeService: sl<ThemeService>()),
  );

  //! Auth - Clean Architecture Setup
  // Step 1: Register HttpService without callback first (to avoid circular dependency)
  sl.registerLazySingleton<HttpService>(() => HttpService(tokenManager: sl()));

  //! Auth - Clean Architecture Setup
  // API Service
  sl.registerLazySingleton<AuthApiService>(
    () => AuthApiService(httpService: sl()),
  );

  // Step 2: Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      httpService: sl(),
      sharedPreferences: sl(),
      tokenManager: sl(),
    ),
  );

  // Step 3: Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), authApiService: sl()),
  );

  // Step 4: Set refresh callback after repository is registered
  sl<HttpService>().onRefreshToken = () async {
    final refreshToken = sl<TokenManager>().getRefreshToken();
    if (refreshToken != null) {
      final result = await sl<AuthRepository>().refreshToken(
        refreshToken: refreshToken,
      );
      // If refresh fails (session expired), logout and navigate to login
      result.fold(
        (failure) async {
          // Clear tokens on failure
          await sl<TokenManager>().clearTokens();
          await sl<SharedPreferences>().remove('user_role');
          // Navigate to login
          navigateToLogin(
            message: 'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.',
          );
        },
        (_) {
          // Success - token refreshed
        },
      );
    }
  };

  // Set unauthorized callback to handle when refresh token is expired
  sl<HttpService>().onUnauthorized = () async {
    // Clear tokens
    await sl<TokenManager>().clearTokens();
    await sl<SharedPreferences>().remove('user_role');
    // Navigate to login screen
    navigateToLogin(
      message: 'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.',
    );
  };

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  sl.registerLazySingleton(() => ResendOtpUseCase(sl()));
  sl.registerLazySingleton(() => RequestPasswordResetUseCase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => RefreshTokenUseCase(sl()));
  sl.registerLazySingleton(() => GetCaptchaUseCase(sl()));

  // Auth BLoC - Clean Architecture
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: sl(),
      registerUseCase: sl(),
      verifyOtpUseCase: sl(),
      resendOtpUseCase: sl(),
      requestPasswordResetUseCase: sl(),
      resetPasswordUseCase: sl(),
      getCurrentUserUseCase: sl(),
      logoutUseCase: sl(),
      getCaptchaUseCase: sl(),
      authRepository: sl(),
    ),
  );
}
