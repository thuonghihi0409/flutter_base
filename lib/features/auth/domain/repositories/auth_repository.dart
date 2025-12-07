import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/two_fa_entity.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  // Auth methods
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? address,
  });
  Future<Either<Failure, void>> verifyOtp({
    required String email,
    required String otpCode,
  });
  Future<Either<Failure, void>> resendOtp({required String email});
  Future<Either<Failure, void>> requestPasswordReset({
    required String email,
    String? captchaCode,
    String? captchaId,
  });
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  });
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> refreshToken({required String refreshToken});
  Future<Either<Failure, UserEntity>> loginWithGoogle({
    required String accessToken,
  });
  Future<Either<Failure, Map<String, String>>> getCaptcha();

  // 2FA methods
  /// Generate 2FA secret and QR code
  Future<Either<Failure, TwoFaEntity>> generate2FA();

  /// Verify 2FA OTP code
  Future<Either<Failure, Map<String, dynamic>>> verify2FA({
    required String code,
  });

  /// Login with 2FA OTP code
  Future<Either<Failure, Map<String, dynamic>>> loginWith2FA({
    required String code,
  });

  /// Save tokens after successful authentication
  Future<Either<Failure, void>> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  /// Deactivate 2FA with OTP code
  Future<Either<Failure, Map<String, dynamic>>> deactivate2FA({
    required String code,
  });
}
