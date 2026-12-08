import 'package:injectable/injectable.dart';
import 'package:sample/data/service/auth_service.dart';
import 'package:sample/data/service/auth_service_interface.dart';

@injectable
class LoginScreenLogic {
  final AuthService _authService;

  LoginScreenLogic(this._authService);
}
