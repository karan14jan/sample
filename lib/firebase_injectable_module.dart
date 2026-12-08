import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FirebaseInjectableModule {

  @lazySingleton
  final firestore = FirebaseFirestore.instance;

  @lazySingleton
  final auth = FirebaseAuth.instance;

}