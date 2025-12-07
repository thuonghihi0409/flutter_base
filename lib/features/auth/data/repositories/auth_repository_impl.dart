import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/error_message_utils.dart';
import '../../domain/entities/two_fa_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';
import '../services/auth_api_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthApiService _authApiService;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthApiService authApiService,
  }) : _remoteDataSource = remoteDataSource,
       _authApiService = authApiService;

  String _buildErrorMessage(Object error, String fallback) {
    final message = ErrorMessageUtils.fromException(error, fallback: fallback);
    return message;
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(_mapUserModelToEntity(userModel));
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.login error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to login')));
    }
  }

  @override
  Future<Either<Failure, void>> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? address,
  }) async {
    try {
      await _remoteDataSource.register(
        fullName: fullName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phoneNumber: phoneNumber,
        dateOfBirth: dateOfBirth,
        gender: gender,
        address: address,
      );
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.register error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to register')));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    try {
      await _remoteDataSource.verifyOtp(email: email, otpCode: otpCode);
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.verifyOtp error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to verify OTP')));
    }
  }

  @override
  Future<Either<Failure, void>> resendOtp({required String email}) async {
    try {
      await _remoteDataSource.resendOtp(email: email);
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.resendOtp error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to resend OTP')));
    }
  }

  @override
  Future<Either<Failure, void>> requestPasswordReset({
    required String email,
    String? captchaCode,
    String? captchaId,
  }) async {
    try {
      await _remoteDataSource.requestPasswordReset(
        email: email,
        captchaCode: captchaCode,
        captchaId: captchaId,
      );
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.requestPasswordReset error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(
          _buildErrorMessage(e, 'Failed to request password reset'),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  }) async {
    try {
      await _remoteDataSource.resetPassword(
        email: email,
        otpCode: otpCode,
        newPassword: newPassword,
      );
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.resetPassword error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to reset password')),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final userModel = await _remoteDataSource.getCurrentUser();
      return Right(userModel != null ? _mapUserModelToEntity(userModel) : null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.getCurrentUser error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to get current user')),
      );
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _remoteDataSource.logout();
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.logout error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to logout')));
    }
  }

  @override
  Future<Either<Failure, void>> refreshToken({
    required String refreshToken,
  }) async {
    try {
      await _remoteDataSource.refreshToken(refreshToken: refreshToken);
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.refreshToken error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to refresh token')),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> loginWithGoogle({
    required String accessToken,
  }) async {
    try {
      final userModel = await _remoteDataSource.loginWithGoogle(
        accessToken: accessToken,
      );
      return Right(_mapUserModelToEntity(userModel));
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.loginWithGoogle error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to login with Google')),
      );
    }
  }

  @override
  Future<Either<Failure, Map<String, String>>> getCaptcha() async {
    try {
      final result = await _remoteDataSource.getCaptcha();
      return Right(result);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.getCaptcha error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to get captcha')),
      );
    }
  }

  @override
  Future<Either<Failure, TwoFaEntity>> generate2FA() async {
    try {
      final twoFaModel = await _authApiService.generate2FA();
      return Right(twoFaModel.toEntity());
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.generate2FA error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to generate 2FA')),
      );
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> verify2FA({
    required String code,
  }) async {
    try {
      final result = await _authApiService.verify2FA(code: code);
      return Right(result);
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.verify2FA error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ServerFailure(_buildErrorMessage(e, 'Failed to verify 2FA')));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> loginWith2FA({
    required String code,
  }) async {
    try {
      final result = await _authApiService.loginWith2FA(code: code);
      return Right(result);
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.loginWith2FA error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to login with 2FA')),
      );
    }
  }

  @override
  Future<Either<Failure, void>> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await _remoteDataSource.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
      return const Right(null);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.saveTokens error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to save tokens')),
      );
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> deactivate2FA({
    required String code,
  }) async {
    try {
      final result = await _authApiService.deactivate2FA(code: code);
      return Right(result);
    } catch (e, stackTrace) {
      debugPrint('AuthRepositoryImpl.deactivate2FA error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return Left(
        ServerFailure(_buildErrorMessage(e, 'Failed to deactivate 2FA')),
      );
    }
  }

  UserEntity _mapUserModelToEntity(UserModel model) {
    return UserEntity(
      id: model.id,
      email: model.email,
      fullName: model.fullName,
      phoneNumber: model.phoneNumber,
      avatar: model.avatar,
      createdAt: model.createdAt,
      isTfaEnabled: model.isTfaEnabled,
    );
  }
}

class AuthRepositoryException implements Exception {
  final String message;

  AuthRepositoryException(this.message);

  @override
  String toString() => 'AuthRepositoryException: $message';
}
