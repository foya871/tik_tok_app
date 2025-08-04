import 'package:json2dart_safe/json2dart.dart';

class AnnVipModel {
  String? content;
  String? createdAt;
  String? id;
  bool? status;
  String? updatedAt;

  AnnVipModel({
    this.content,
    this.createdAt,
    this.id,
    this.status,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  AnnVipModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }

  static AnnVipModel toBean(Map<String, dynamic> json) =>
      AnnVipModel.fromJson(json);
}
