import 'package:flutter/material.dart';

class MyAnimationPage extends StatefulWidget {
  const MyAnimationPage({super.key});

  @override
  State<MyAnimationPage> createState() => _MyAnimationPageState();
}

class _MyAnimationPageState extends State<MyAnimationPage> {
  var colorBoxOne = Colors.blue;
  var colorBoxTwo = Colors.green;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 400),
              width: double.infinity,
              height: 60,
              color: colorBoxOne,
              child: InkWell(
                onTap: () {
                  setState(() {
                    colorBoxOne = Colors.deepOrange;
                  });
                },
                child: Center(
                  child: Container(
                    width: 100,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.rectangle,
                    ),
                    child: Center(child: Text('Change Blue')),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: colorBoxTwo,
              child: InkWell(
                onTap: () {
                  setState(() {
                    colorBoxTwo = Colors.cyan;
                  });
                },
                child: Center(
                  child: Container(
                    width: 100,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.rectangle,
                    ),
                    child: Center(child: Text('Change Green')),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
