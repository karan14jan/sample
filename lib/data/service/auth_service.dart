import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:sample/data/service/auth_service_interface.dart';
import 'package:sample/data/user_model.dart';

@LazySingleton(as: AuthServiceInterface)
class AuthService implements AuthServiceInterface {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthService(this._firebaseAuth, this._firestore);

  @override
  void register({
    required String email,
    required String password,
    required UserModel user,
  }) {}

  @override
  void forgotPassword({required String email}) {
    // TODO: implement forgotPassword
  }

  @override
  void login({required String email, required String password}) {
    // TODO: implement login
  }
}
