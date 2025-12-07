import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class VerifyOtpUseCase implements UseCase<void, VerifyOtpParams> {
  final AuthRepository repository;

  VerifyOtpUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(VerifyOtpParams params) async {
    return await repository.verifyOtp(
      email: params.email,
      otpCode: params.otpCode,
    );
  }
}

class VerifyOtpParams extends Equatable {
  final String email;
  final String otpCode;

  const VerifyOtpParams({required this.email, required this.otpCode});

  @override
  List<Object?> get props => [email, otpCode];
}
