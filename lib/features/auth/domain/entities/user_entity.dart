import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String fullName;
  final String? phoneNumber;
  final String? avatar;
  final DateTime? createdAt;
  final bool isTfaEnabled;

  const UserEntity({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    this.avatar,
    this.createdAt,
    this.isTfaEnabled = false,
  });

  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    phoneNumber,
    avatar,
    createdAt,
    isTfaEnabled,
  ];
}
