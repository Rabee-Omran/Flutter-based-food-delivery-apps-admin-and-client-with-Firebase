import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(RegisterParams params) async {
    return await repository.register(
      email: params.email,
      password: params.password,
      name: params.name,
      username: params.username,
      phone: params.phone,
      address: params.address,
    );
  }
}

class RegisterParams extends Equatable {
  final String email;
  final String password;
  final String name;
  final String username;
  final String phone;
  final String address;

  const RegisterParams({
    required this.email,
    required this.password,
    required this.name,
    required this.username,
    required this.phone,
    required this.address,
  });

  @override
  List<Object?> get props => [email, password, name, username, phone, address];
}
