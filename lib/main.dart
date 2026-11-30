import 'package:flutter/material.dart';
import 'package:sample/presentation/my_animation_page.dart';
import 'package:sample/presentation/project_list.dart';
import 'package:sample/presentation/tween_animation_page.dart';

void main() {
  // Role-based Access
  // Applicant, Consultant, Investor, Admin

  runApp(MaterialApp(home: MyApp()));
}

class Applicant {
  void register() {
    print("Register");
  }
}

class Consultant extends Applicant{
  void createCommunicationChannel(){
    print("Create channel");
  }
}

class Investor with CanInvest{

}

class Admin extends Consultant with CanInvest {

}

mixin CanInvest {
  void invest(){
    print("Make investment");
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProjectList());
  }
}

class MyFirstStatefulWidget extends StatefulWidget {
  const MyFirstStatefulWidget({super.key});

  @override
  State<MyFirstStatefulWidget> createState() => _MyFirstStatefulWidgetState();
}

class _MyFirstStatefulWidgetState extends State<MyFirstStatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
