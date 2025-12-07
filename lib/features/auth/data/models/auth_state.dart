import 'package:equatable/equatable.dart';

import 'user.dart';

enum AuthLoadingType {
  login,
  register,
  passwordRecovery,
  otpVerification,
  otpResend,
  passwordReset,
}

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  final AuthLoadingType type;

  const AuthLoading({required this.type});

  @override
  List<Object?> get props => [type];
}

class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated({required this.user});

  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthPasswordRecoverySuccess extends AuthState {
  final String message;

  const AuthPasswordRecoverySuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthOtpVerificationSuccess extends AuthState {
  final String message;

  const AuthOtpVerificationSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthOtpResendSuccess extends AuthState {
  const AuthOtpResendSuccess();
}

class AuthRegistrationPending extends AuthState {
  final String email;
  final String message;

  const AuthRegistrationPending({required this.email, required this.message});

  @override
  List<Object?> get props => [email, message];
}

class AuthRegistrationSuccess extends AuthState {
  final String message;
  final String? userId;

  const AuthRegistrationSuccess({required this.message, this.userId});

  @override
  List<Object?> get props => [message, userId];
}

class AuthPasswordResetSuccess extends AuthState {
  final String message;

  const AuthPasswordResetSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}
