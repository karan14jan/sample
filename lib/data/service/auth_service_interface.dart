import 'package:sample/data/user_model.dart';

abstract class AuthServiceInterface {
  void register({required String email, required String password, required UserModel user});

  void login({required String email, required String password});

  void forgotPassword({required String email});
}