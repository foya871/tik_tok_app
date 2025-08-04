import 'package:json2dart_safe/json2dart.dart';

import 'tag_list.dart';

class ComicsClassifyCellModel {
  int? classId;
  DateTime? createdAt;
  String? id;
  String? logo;
  int? sortNum;
  int? status;
  List<TagList>? tagList;
  String? title;
  int? type;
  DateTime? updatedAt;

  ComicsClassifyCellModel({
    this.classId,
    this.createdAt,
    this.id,
    this.logo,
    this.sortNum,
    this.status,
    this.tagList,
    this.title,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('id', id)
      ..put('logo', logo)
      ..put('sortNum', sortNum)
      ..put('status', status)
      ..put('tagList', tagList?.map((e) => e.toJson()).toList())
      ..put('title', title)
      ..put('type', type)
      ..put('updatedAt', updatedAt?.toIso8601String());
  }

  ComicsClassifyCellModel.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    id = json.asString('id');
    logo = json.asString('logo');
    sortNum = json.asInt('sortNum');
    status = json.asInt('status');
    tagList = json.asList('tagList')?.map((e) => TagList.fromJson(e)).toList();
    title = json.asString('title');
    type = json.asInt('type');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
  }

  static ComicsClassifyCellModel toBean(Map<String, dynamic> json) =>
      ComicsClassifyCellModel.fromJson(json);
}
