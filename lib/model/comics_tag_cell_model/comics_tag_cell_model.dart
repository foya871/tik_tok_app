import 'package:json2dart_safe/json2dart.dart';

class ComicsTagCellModel {
  DateTime? createdAt;
  String? id;
  int? sortNum;
  int? status;
  int? tagId;
  String? title;
  DateTime? updatedAt;

  ComicsTagCellModel({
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
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('id', id)
      ..put('sortNum', sortNum)
      ..put('status', status)
      ..put('tagId', tagId)
      ..put('title', title)
      ..put('updatedAt', updatedAt?.toIso8601String());
  }

  ComicsTagCellModel.fromJson(Map<String, dynamic> json) {
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    id = json.asString('id');
    sortNum = json.asInt('sortNum');
    status = json.asInt('status');
    tagId = json.asInt('tagId');
    title = json.asString('title');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
  }

  static ComicsTagCellModel toBean(Map<String, dynamic> json) =>
      ComicsTagCellModel.fromJson(json);
}
