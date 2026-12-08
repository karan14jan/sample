// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:sample/data/service/auth_service.dart' as _i1016;
import 'package:sample/data/service/auth_service_interface.dart' as _i232;
import 'package:sample/firebase_injectable_module.dart' as _i553;
import 'package:sample/presentation/login_screen_logic.dart' as _i426;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseInjectableModule = _$FirebaseInjectableModule();
    gh.factory<_i974.FirebaseFirestore>(
      () => firebaseInjectableModule.firestore,
    );
    gh.factory<_i59.FirebaseAuth>(() => firebaseInjectableModule.auth);
    gh.lazySingleton<_i232.AuthServiceInterface>(
      () => _i1016.AuthService(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i426.LoginScreenLogic>(
      () => _i426.LoginScreenLogic(gh<_i1016.AuthService>()),
    );
    return this;
  }
}

class _$FirebaseInjectableModule extends _i553.FirebaseInjectableModule {}
