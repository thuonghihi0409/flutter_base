import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/services/http_service.dart';
import '../../../../core/services/token_manager.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';
import 'auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpService httpService;
  final SharedPreferences sharedPreferences;
  final TokenManager tokenManager;

  AuthRemoteDataSourceImpl({
    required this.httpService,
    required this.sharedPreferences,
    required this.tokenManager,
  });

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await httpService.post(
      '/auth/login',
      body: {'username': email, 'password': password, "service": "user"},
    );

    // Parse login response with tokens
    final loginResponse = LoginResponseModel.fromJson(response);

    // Save tokens using TokenManager
    await tokenManager.saveTokens(
      accessToken: loginResponse.accessToken,
      refreshToken: loginResponse.refreshToken,
    );

    // Save user role
    await sharedPreferences.setString('user_role', loginResponse.role);

    // Decode user info from access token or fetch from API
    // For now, create user from email
    final user = UserModel(
      id: _getUserIdFromToken(loginResponse.accessToken),
      email: email,
      fullName: email.split('@')[0], // Temporary - should fetch from API
      isTfaEnabled: loginResponse.isTfaEnabled,
    );

    return user;
  }

  String _getUserIdFromToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return '';

      final payload = parts[1];
      // Decode JWT payload to get user ID
      // This is a simplified version - in production use a JWT library
      return payload.substring(0, 10); // Temporary ID from token
    } catch (e) {
      return '';
    }
  }

  @override
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? address,
  }) async {
    final Map<String, dynamic> body = {
      'name': fullName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
    };

    if (phoneNumber != null) body['phoneNumber'] = phoneNumber;
    if (dateOfBirth != null) body['dateOfBirth'] = dateOfBirth;
    if (gender != null) body['gender'] = gender;
    if (address != null) body['address'] = address;

    await httpService.post('/user/register', body: body);
  }

  @override
  Future<void> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    await httpService.post(
      '/user/verify-otp',
      body: {'email': email, 'otp': otpCode},
    );
  }

  @override
  Future<void> resendOtp({required String email}) async {
    await httpService.post('/user/resend-otp', body: {'email': email});
  }

  @override
  Future<void> requestPasswordReset({
    required String email,
    String? captchaCode,
    String? captchaId,
  }) async {
    final Map<String, dynamic> body = {
      'email': email,
      'captchaCode': captchaCode ?? '',
      'captchaId': captchaId ?? '',
    };

    await httpService.post('/user/forgot-password/request', body: body);
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  }) async {
    await httpService.post(
      '/user/forgot-password/confirm',
      body: {
        'email': email,
        'code': otpCode,
        'newPassword': newPassword,
        'confirmPassword': newPassword,
      },
    );
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final token = tokenManager.getAccessToken();
    if (token == null) return null;

    try {
      final response = await httpService.get(
        '/user/profile',
        requiresAuth: true,
      );

      return UserModel.fromJson(response['data']);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> logout() async {
    try {
      // Call logout API to invalidate session on server
      await httpService.post('/auth/logout', requiresAuth: true);
    } catch (e) {
      // Even if API call fails, still clear local tokens
      print('⚠️ Logout API failed: $e');
    } finally {
      // Always clear tokens and user data locally
      await tokenManager.clearTokens();
      await sharedPreferences.remove('user_role');
    }
  }

  @override
  Future<UserModel> loginWithGoogle({required String accessToken}) async {
    final response = await httpService.post(
      '/auth/google/login',
      body: {'access': accessToken},
    );

    // Parse login response with tokens
    final loginResponse = LoginResponseModel.fromJson(response);

    // Save tokens using TokenManager
    await tokenManager.saveTokens(
      accessToken: loginResponse.accessToken,
      refreshToken: loginResponse.refreshToken,
    );

    // Save user role
    await sharedPreferences.setString('user_role', loginResponse.role);

    // Create user from Google response
    final user = UserModel(
      id: _getUserIdFromToken(loginResponse.accessToken),
      email: response['email'] ?? '',
      fullName: response['name'] ?? response['email']?.split('@')[0] ?? '',
      isTfaEnabled: loginResponse.isTfaEnabled,
    );

    return user;
  }

  @override
  Future<void> refreshToken({required String refreshToken}) async {
    try {
      final response = await httpService.post(
        '/auth/refresh-token',
        body: {'refresh_token': refreshToken},
      );

      // Parse new access token (response only contains access_token)
      final newAccessToken = response['access_token'] ?? '';

      if (newAccessToken.isEmpty) {
        throw const RefreshTokenExpiredException(
          'Access token not found in refresh token response',
        );
      }

      // Save new access token while keeping the existing refresh token
      await tokenManager.saveTokens(
        accessToken: newAccessToken,
        refreshToken: refreshToken,
      );
    } on UnauthorizedException {
      // Refresh token has expired - throw specific exception
      throw const RefreshTokenExpiredException(
        'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.',
      );
    } on ServerException catch (e) {
      if (e.statusCode == 401 || e.statusCode == 403) {
        throw const RefreshTokenExpiredException(
          'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.',
        );
      }
      rethrow;
    }
  }

  @override
  Future<Map<String, String>> getCaptcha() async {
    final response = await httpService.get('/user/captcha');

    return {
      'captchaCode': response['captchaCode'] ?? '',
      'captchaId': response['captchaId'] ?? '',
    };
  }

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    // Save tokens using TokenManager
    await tokenManager.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
