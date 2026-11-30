import 'package:flutter/material.dart';
import 'package:sample/common/app_strings.dart';
import 'package:sample/data/project_model.dart';
import 'package:sample/presentation/detail_page.dart';

class ProjectList extends StatefulWidget {
  ProjectList({super.key});

  @override
  State<ProjectList> createState() => _ProjectListState();
}

class _ProjectListState extends State<ProjectList> {
  List<ProjectModel> list = [];

  @override
  void initState() {
    list.addAll(
      projectData.map((item) => ProjectModel.fromJson(item)).toList(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ListView.separated(
            itemCount: projectData.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailPage(item: list[index]),
                    ),
                  );
                },
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                    child: Hero(tag: 'image-${list[index].image}',
                    child: Image.asset(list[index].image!)),
                  ),
                  title: Text(list[index].heading!),
                  subtitle: Text(list[index].subHeading!),
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Container(
                height: 1.0,
                width: double.infinity,
                color: Colors.grey,
              );
            },
          ),
        ],
      ),
    );
  }
}
