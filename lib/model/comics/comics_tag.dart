import 'package:json2dart_safe/json2dart.dart';

class ComicsTagModel {
  String? createdAt;
  String? id;
  int? sortNum;
  int? status;
  int? tagId;
  String? title;
  String? updatedAt;

  ComicsTagModel({
    this.createdAt,
    this.id,
    this.sortNum,
    this.status,
    this.tagId,
    this.title,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('sortNum', sortNum)
      ..put('status', status)
      ..put('tagId', tagId)
      ..put('title', title)
      ..put('updatedAt', updatedAt);
  }

  ComicsTagModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    sortNum = json.asInt('sortNum');
    status = json.asInt('status');
    tagId = json.asInt('tagId');
    title = json.asString('title');
    updatedAt = json.asString('updatedAt');
  }

  static ComicsTagModel toBean(Map<String, dynamic> json) =>
      ComicsTagModel.fromJson(json);
}
