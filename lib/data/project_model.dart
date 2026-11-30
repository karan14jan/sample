import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'project_model.freezed.dart';
part 'project_model.g.dart';

@freezed
abstract class ProjectModel with _$ProjectModel {
  const factory ProjectModel({
    String? image,
    String? heading,
    String? subHeading
}) = _ProjectModel;

 factory ProjectModel.fromJson(Map<String, dynamic> json) => _$ProjectModelFromJson(json);
}