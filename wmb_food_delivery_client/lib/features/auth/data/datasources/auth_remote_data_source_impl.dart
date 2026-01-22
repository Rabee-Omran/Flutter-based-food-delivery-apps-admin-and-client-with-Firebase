import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/connectivity_checker.dart';
import '../../../../core/utils/session_manager.dart';
import '../models/user_model.dart';
import 'auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  final ConnectivityChecker connectivityChecker;
  final SessionManager sessionManager;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
    required this.connectivityChecker,
    required this.sessionManager,
  });

  @override
  Future<UserModel> login(String username, String password) async {
    try {
      final hasConnection = await connectivityChecker.hasConnection();
      if (!hasConnection) {
        throw const NoInternetException();
      }

      final userDoc = await firestore
          .collection('users')
          .where('username', isEqualTo: username)
          .limit(1)
          .get();

      if (userDoc.docs.isEmpty) {
        throw const AuthException('usernameNotFound');
      }

      final userData = userDoc.docs.first.data();
      final email = userData['email'] as String;

      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        throw const AuthException('userNotFoundError');
      }

      final token = await userCredential.user!.getIdToken();
      if (token != null) {
        await sessionManager.saveAuthToken(token);
        await sessionManager.saveUserId(userCredential.user!.uid);
      }

      return UserModel.fromJson(userData);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getAuthErrorMessage(e.code));
    } catch (e) {
      if (e is NoInternetException || e is AuthException) rethrow;
      throw AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
    required String username,
    required String phone,
    required String address,
  }) async {
    try {
      final hasConnection = await connectivityChecker.hasConnection();
      if (!hasConnection) {
        throw const NoInternetException();
      }

      final usernameCheck = await firestore
          .collection('users')
          .where('username', isEqualTo: username)
          .limit(1)
          .get();

      if (usernameCheck.docs.isNotEmpty) {
        throw const AuthException('usernameAlreadyInUse');
      }

      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        throw const AuthException('failedToCreateUser');
      }

      final uid = userCredential.user!.uid;
      final userModel = UserModel(
        id: uid,
        email: email,
        name: name,
        username: username,
        phone: phone,
        address: address,
      );

      await firestore.collection('users').doc(uid).set(userModel.toJson());

      final token = await userCredential.user!.getIdToken();
      if (token != null) {
        await sessionManager.saveAuthToken(token);
        await sessionManager.saveUserId(uid);
      }

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getAuthErrorMessage(e.code));
    } catch (e) {
      if (e is NoInternetException || e is AuthException) rethrow;
      throw AuthException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return null;

      final doc = await firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      return UserModel.fromJson(doc.data()!);
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      firebaseAuth.signOut();
      sessionManager.clearAuthToken();
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'userNotFound';
      case 'wrong-password':
        return 'wrongPassword';
      case 'email-already-in-use':
        return 'emailAlreadyInUse';
      case 'invalid-email':
        return 'invalidEmail';
      case 'weak-password':
        return 'weakPassword';
      case 'user-disabled':
        return 'userDisabled';
      case 'too-many-requests':
        return 'tooManyRequests';
      case 'operation-not-allowed':
        return 'operationNotAllowed';
      default:
        return 'authenticationFailed';
    }
  }
}
