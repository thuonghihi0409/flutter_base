import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class GetCaptchaUseCase implements UseCase<Map<String, String>, NoParams> {
  final AuthRepository repository;

  GetCaptchaUseCase(this.repository);

  @override
  Future<Either<Failure, Map<String, String>>> call(NoParams params) async {
    return await repository.getCaptcha();
  }
}
