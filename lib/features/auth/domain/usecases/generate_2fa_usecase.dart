import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/two_fa_entity.dart';
import '../repositories/auth_repository.dart';

class Generate2FAUsecase implements UseCase<TwoFaEntity, NoParams> {
  final AuthRepository _repository;

  Generate2FAUsecase(this._repository);

  @override
  Future<Either<Failure, TwoFaEntity>> call(NoParams params) async {
    return await _repository.generate2FA();
  }
}
