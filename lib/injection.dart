import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:sample/injection.config.dart';

final getIt = GetIt.instance;

@injectableInit
void configureDI(String environment){
  getIt.init(environment: environment);
}