import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Wrap(
        children: [
          Text("HI All"),
          Container(height: 2,),
          Container(
            color: Colors.amber[700],
            child: Text("Hi Ashraff"),
          ),
          Container(
            color: Colors.black38,
            child: Text("Hi Ashraff"),
            decoration: BoxDecoration(),
          ),
        ],
      ),
    );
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

