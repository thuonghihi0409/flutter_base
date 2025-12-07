import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class RequestPasswordResetUseCase
    implements UseCase<void, RequestPasswordResetParams> {
  final AuthRepository repository;

  RequestPasswordResetUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RequestPasswordResetParams params) async {
    return await repository.requestPasswordReset(
      email: params.email,
      captchaCode: params.captchaCode,
      captchaId: params.captchaId,
    );
  }
}

class RequestPasswordResetParams extends Equatable {
  final String email;
  final String? captchaCode;
  final String? captchaId;

  const RequestPasswordResetParams({
    required this.email,
    this.captchaCode,
    this.captchaId,
  });

  @override
  List<Object?> get props => [email, captchaCode, captchaId];
}
