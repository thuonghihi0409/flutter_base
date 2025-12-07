import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class Verify2FAUsecase
    implements UseCase<Map<String, dynamic>, Verify2FAParams> {
  final AuthRepository _repository;

  Verify2FAUsecase(this._repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(
    Verify2FAParams params,
  ) async {
    return await _repository.verify2FA(code: params.code);
  }
}

class Verify2FAParams extends Equatable {
  final String code;

  const Verify2FAParams({required this.code});

  @override
  List<Object> get props => [code];
}
