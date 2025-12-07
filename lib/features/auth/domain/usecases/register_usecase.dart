import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<void, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RegisterParams params) async {
    return await repository.register(
      fullName: params.fullName,
      email: params.email,
      password: params.password,
      confirmPassword: params.confirmPassword,
      phoneNumber: params.phoneNumber,
      dateOfBirth: params.dateOfBirth,
      gender: params.gender,
      address: params.address,
    );
  }
}

class RegisterParams extends Equatable {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String? gender;
  final String? address;

  const RegisterParams({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.address,
  });

  @override
  List<Object?> get props => [
    fullName,
    email,
    password,
    confirmPassword,
    phoneNumber,
    dateOfBirth,
    gender,
    address,
  ];
}
