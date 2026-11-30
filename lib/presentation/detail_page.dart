import 'package:flutter/material.dart';
import 'package:sample/data/project_model.dart';

class DetailPage extends StatefulWidget {
  final ProjectModel item;

  const DetailPage({super.key, required this.item});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _tween;
  bool isSaved = false;

  @override
  void initState() {
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );
    _tween = ColorTween(
      begin: Colors.grey,
      end: Colors.green,
    ).animate(_controller);
    _controller.addListener((){
      print(_tween.value);
    });
    _controller.addStatusListener((status){
      if(status.isCompleted){
        setState(() {
          isSaved = true;
        });
      } else if(status.isDismissed){
        setState(() {
          isSaved = false;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 200,
            child: Hero(
              tag: 'image-${widget.item.image}',
              child: Image.asset(widget.item.image!),
            ),
          ),
          SizedBox(height: 10),
          AnimatedBuilder(
            child: Container(width: 40, height: 40, color: _tween.value,),
            animation: _controller,
            builder: (context, child) {
              return InkWell(
                onTap: () {
                  if(isSaved == false){
                    _controller.forward();
                  } else {
                    _controller.reverse();
                  }
                },
                child: Container(child: child),
              );
            },
          ),
          SizedBox(height: 10),
          Text(
            widget.item.heading!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10),
          Text(
            widget.item.subHeading!,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
