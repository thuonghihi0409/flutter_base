import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? address,
  });

  Future<void> verifyOtp({required String email, required String otpCode});

  Future<void> resendOtp({required String email});

  Future<void> requestPasswordReset({
    required String email,
    String? captchaCode,
    String? captchaId,
  });

  Future<void> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  });

  Future<UserModel?> getCurrentUser();

  Future<void> logout();

  Future<void> refreshToken({required String refreshToken});

  Future<UserModel> loginWithGoogle({required String accessToken});

  Future<Map<String, String>> getCaptcha();

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
}
