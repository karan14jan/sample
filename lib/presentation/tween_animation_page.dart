import 'package:flutter/material.dart';

class TweenAnimationPage extends StatefulWidget {
  const TweenAnimationPage({super.key});

  @override
  State<TweenAnimationPage> createState() => _TweenAnimationPageState();
}

class _TweenAnimationPageState extends State<TweenAnimationPage> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      child: Text(
        "Hey! Hi Ashraff",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      tween: Tween(begin: 1.0, end: 10.0),
      duration: Duration(milliseconds: 800),
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(value),
          child: child,
        );
      },
    );
  }
}
