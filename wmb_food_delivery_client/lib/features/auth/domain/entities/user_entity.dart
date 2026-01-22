import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final String username;
  final String phone;
  final String address;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.username,
    required this.phone,
    required this.address,
  });

  @override
  List<Object?> get props => [id, email, name, username, phone, address];

  @override
  String toString() {
    return 'UserEntity(id: $id, email: $email, name: $name, username: $username, phone: $phone, address: $address)';
  }
}
