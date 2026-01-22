import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  const LoginRequested({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String username;
  final String phone;
  final String address;

  const RegisterRequested({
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

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
