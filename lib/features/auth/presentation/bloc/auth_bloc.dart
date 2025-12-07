import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/get_captcha_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/request_password_reset_usecase.dart';
import '../../domain/usecases/resend_otp_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import '../../data/models/auth_state.dart';
import '../../data/models/login_request.dart';
import '../../data/models/register_request.dart';
import '../../data/models/user.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final LoginRequest loginRequest;

  const AuthLoginRequested({required this.loginRequest});

  @override
  List<Object?> get props => [loginRequest];
}

class AuthRegisterRequested extends AuthEvent {
  final RegisterRequest registerRequest;

  const AuthRegisterRequested({required this.registerRequest});

  @override
  List<Object?> get props => [registerRequest];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class AuthPasswordRecoveryRequested extends AuthEvent {
  final String email;
  final String? captchaCode;
  final String? captchaId;

  const AuthPasswordRecoveryRequested({
    required this.email,
    this.captchaCode,
    this.captchaId,
  });

  @override
  List<Object?> get props => [email, captchaCode, captchaId];
}

class AuthOtpVerificationRequested extends AuthEvent {
  final String email;
  final String otpCode;
  final bool isRegistration;

  const AuthOtpVerificationRequested({
    required this.email,
    required this.otpCode,
    this.isRegistration = false,
  });

  @override
  List<Object?> get props => [email, otpCode, isRegistration];
}

class AuthOtpResendRequested extends AuthEvent {
  final String email;

  const AuthOtpResendRequested({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthPasswordResetRequested extends AuthEvent {
  final String email;
  final String newPassword;

  const AuthPasswordResetRequested({
    required this.email,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [email, newPassword];
}

class AuthPasswordResetWithOtpRequested extends AuthEvent {
  final String email;
  final String otpCode;
  final String newPassword;

  const AuthPasswordResetWithOtpRequested({
    required this.email,
    required this.otpCode,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [email, otpCode, newPassword];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final RequestPasswordResetUseCase _requestPasswordResetUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCaptchaUseCase _getCaptchaUseCase;
  final AuthRepository _authRepository;

  AuthBloc({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
    required RequestPasswordResetUseCase requestPasswordResetUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCaptchaUseCase getCaptchaUseCase,
    required AuthRepository authRepository,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       _resendOtpUseCase = resendOtpUseCase,
       _requestPasswordResetUseCase = requestPasswordResetUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       _getCurrentUserUseCase = getCurrentUserUseCase,
       _logoutUseCase = logoutUseCase,
       _getCaptchaUseCase = getCaptchaUseCase,
       _authRepository = authRepository,
       super(const AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthPasswordRecoveryRequested>(_onPasswordRecoveryRequested);
    on<AuthOtpVerificationRequested>(_onOtpVerificationRequested);
    on<AuthOtpResendRequested>(_onOtpResendRequested);
    on<AuthPasswordResetRequested>(_onPasswordResetRequested);
    on<AuthPasswordResetWithOtpRequested>(_onPasswordResetWithOtpRequested);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.login));

    final result = await _loginUseCase(
      LoginParams(
        email: event.loginRequest.username, // Using username as email
        password: event.loginRequest.password,
      ),
    );

    result.fold((failure) => emit(AuthError(message: failure.message)), (
      userEntity,
    ) {
      // Convert UserEntity to old User model for backward compatibility
      final user = User(
        id: userEntity.id,
        username: userEntity.email.split('@')[0],
        email: userEntity.email,
        fullName: userEntity.fullName,
        phoneNumber: userEntity.phoneNumber,
        lastLoginAt: DateTime.now(),
      );

      emit(AuthAuthenticated(user: user));
    });
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.register));

    final result = await _registerUseCase(
      RegisterParams(
        fullName: event.registerRequest.fullName,
        email: event.registerRequest.email,
        password: event.registerRequest.password,
        confirmPassword: event.registerRequest.confirmPassword,
        phoneNumber: event.registerRequest.phoneNumber,
        dateOfBirth: event.registerRequest.dateOfBirth,
        gender: event.registerRequest.gender,
        address: event.registerRequest.address,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(
        AuthRegistrationPending(
          email: event.registerRequest.email,
          message: 'otpSentToEmail', // Will be localized in UI
        ),
      ),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.login));

    final result = await _logoutUseCase(NoParams());

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.login));

    final result = await _getCurrentUserUseCase(NoParams());

    result.fold((failure) => emit(const AuthUnauthenticated()), (userEntity) {
      if (userEntity != null) {
        final user = User(
          id: userEntity.id,
          username: userEntity.email.split('@')[0],
          email: userEntity.email,
          fullName: userEntity.fullName,
          phoneNumber: userEntity.phoneNumber,
          lastLoginAt: DateTime.now(),
        );
        emit(AuthAuthenticated(user: user));
      } else {
        emit(const AuthUnauthenticated());
      }
    });
  }

  Future<void> _onPasswordRecoveryRequested(
    AuthPasswordRecoveryRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.passwordRecovery));

    final result = await _requestPasswordResetUseCase(
      RequestPasswordResetParams(
        email: event.email,
        captchaCode: event.captchaCode,
        captchaId: event.captchaId,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(
        const AuthPasswordRecoverySuccess(
          message: 'passwordRecoveryEmailSent', // Will be localized in UI
        ),
      ),
    );
  }

  Future<Map<String, String>> getCaptcha() async {
    final result = await _getCaptchaUseCase(NoParams());

    return result.fold(
      (failure) => {'captchaCode': '', 'captchaId': ''},
      (captcha) => captcha,
    );
  }

  Future<void> _onOtpVerificationRequested(
    AuthOtpVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.otpVerification));

    final result = await _verifyOtpUseCase(
      VerifyOtpParams(email: event.email, otpCode: event.otpCode),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(
        const AuthOtpVerificationSuccess(
          message: 'otpVerificationSuccess',
        ), // Will be localized in UI
      ),
    );
  }

  Future<void> _onOtpResendRequested(
    AuthOtpResendRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.otpResend));

    final result = await _resendOtpUseCase(ResendOtpParams(email: event.email));

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthOtpResendSuccess()),
    );
  }

  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.passwordReset));

    final result = await _resetPasswordUseCase(
      ResetPasswordParams(
        email: event.email,
        otpCode: '', // Empty OTP for this flow
        newPassword: event.newPassword,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(
        const AuthPasswordResetSuccess(
          message: 'passwordResetSuccess', // Will be localized in UI
        ),
      ),
    );
  }

  Future<void> _onPasswordResetWithOtpRequested(
    AuthPasswordResetWithOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(type: AuthLoadingType.passwordReset));

    final result = await _resetPasswordUseCase(
      ResetPasswordParams(
        email: event.email,
        otpCode: event.otpCode,
        newPassword: event.newPassword,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(
        const AuthPasswordResetSuccess(
          message: 'passwordResetSuccess', // Will be localized in UI
        ),
      ),
    );
  }

}
