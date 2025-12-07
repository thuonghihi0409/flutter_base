import '../../../../core/error/exceptions.dart';
import '../../../../core/services/http_service.dart';
import '../models/two_fa_model.dart';

class AuthApiService {
  final HttpService _httpService;

  AuthApiService({required HttpService httpService})
    : _httpService = httpService;

  /// Generate 2FA secret and QR code
  Future<TwoFaModel> generate2FA() async {
    try {
      final response = await _httpService.post('/auth/2fa', requiresAuth: true);

      return TwoFaModel.fromJson(response);
    } catch (e) {
      if (e is AuthApiException) {
        rethrow;
      }
      throw AuthApiException('Failed to generate 2FA: $e', 0);
    }
  }

  /// Verify 2FA OTP code
  Future<Map<String, dynamic>> verify2FA({required String code}) async {
    try {
      final response = await _httpService.post(
        '/auth/2fa/verify',
        body: {'code': code},
        requiresAuth: true,
        suppressUnauthorizedCallback: true,
        skipTokenRefresh: true,
      );

      return response;
    } on UnauthorizedException catch (e) {
      throw AuthenticationException(e.message);
    } on AuthApiException {
      rethrow;
    } on AuthenticationException {
      rethrow;
    } catch (e) {
      throw AuthApiException('Failed to verify 2FA: $e', 0);
    }
  }

  /// Login with 2FA OTP code
  Future<Map<String, dynamic>> loginWith2FA({required String code}) async {
    try {
      final response = await _httpService.post(
        '/auth/2fa/login',
        body: {'code': code},
        requiresAuth: true,
        skipTokenRefresh: true, // Skip token refresh for 2FA login
        suppressUnauthorizedCallback: true,
      );

      return response;
    } on UnauthorizedException catch (e) {
      throw AuthenticationException(e.message);
    } catch (e) {
      if (e is AuthApiException) {
        rethrow;
      }
      throw AuthApiException('Failed to login with 2FA: $e', 0);
    }
  }

  /// Deactivate 2FA with OTP code
  Future<Map<String, dynamic>> deactivate2FA({required String code}) async {
    try {
      final response = await _httpService.put(
        '/auth/2fa',
        body: {'code': code},
        requiresAuth: true,
        suppressUnauthorizedCallback: true,
      );

      return response;
    } on UnauthorizedException catch (e) {
      throw AuthenticationException(e.message);
    } on AuthApiException {
      rethrow;
    } catch (e) {
      throw AuthApiException('Failed to deactivate 2FA: $e', 0);
    }
  }
}

class AuthApiException implements Exception {
  final String message;
  final int statusCode;

  AuthApiException(this.message, this.statusCode);

  @override
  String toString() => 'AuthApiException: $message (Status: $statusCode)';
}
