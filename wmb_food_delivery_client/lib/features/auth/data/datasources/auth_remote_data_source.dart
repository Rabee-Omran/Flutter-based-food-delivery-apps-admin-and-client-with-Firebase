import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String username, String password);

  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
    required String username,
    required String phone,
    required String address,
  });

  Future<UserModel?> getCurrentUser();

  Future<void> logout();
}
