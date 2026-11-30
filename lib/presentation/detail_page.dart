import 'package:flutter/material.dart';
import 'package:sample/data/project_model.dart';

class DetailPage extends StatelessWidget {
  final ProjectModel item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 200,
            child: Image.asset(item.image!),
          ),
          SizedBox(height: 10,),
          Text(
            item.heading!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10,),
          Text(
            item.subHeading!,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
