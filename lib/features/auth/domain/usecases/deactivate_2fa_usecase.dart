import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class Deactivate2FAUsecase
    implements UseCase<Map<String, dynamic>, Deactivate2FAParams> {
  final AuthRepository repository;

  Deactivate2FAUsecase(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(
    Deactivate2FAParams params,
  ) async {
    return await repository.deactivate2FA(code: params.code);
  }
}

class Deactivate2FAParams extends Equatable {
  final String code;

  const Deactivate2FAParams({required this.code});

  @override
  List<Object?> get props => [code];
}
