import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/connectivity_checker.dart';
import '../../../auth/data/models/user_model.dart';
import 'profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;
  final ConnectivityChecker connectivityChecker;

  ProfileRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseAuth,
    required this.connectivityChecker,
  });

  @override
  Future<UserModel> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    final hasConnection = await connectivityChecker.hasConnection();
    if (!hasConnection) {
      throw const NoInternetException();
    }

    try {
      final user = firebaseAuth.currentUser;
      if (user == null) throw const AuthException('userNotAuthenticated');

      final docRef = firestore.collection('users').doc(user.uid);
      await docRef.update({'name': name, 'phone': phone, 'address': address});

      final updatedDoc = await docRef.get();
      if (!updatedDoc.exists) throw const AuthException('userNotFound');

      return UserModel.fromJson(updatedDoc.data()!);
    } catch (e) {
      if (e is NoInternetException || e is AuthException) rethrow;
      throw AuthException(e.toString());
    }
  }
}
