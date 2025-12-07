import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginWithGoogleUseCase
    implements UseCase<UserEntity, LoginWithGoogleParams> {
  final AuthRepository repository;

  LoginWithGoogleUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(LoginWithGoogleParams params) async {
    return await repository.loginWithGoogle(accessToken: params.accessToken);
  }
}

class LoginWithGoogleParams extends Equatable {
  final String accessToken;

  const LoginWithGoogleParams({required this.accessToken});

  @override
  List<Object?> get props => [accessToken];
}
