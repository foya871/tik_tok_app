import 'package:json2dart_safe/json2dart.dart';

class MineTabconfigsModel {
  String? createdAt;
  String? id;
  String? img;
  bool? status;
  int? type;
  String? updatedAt;

  MineTabconfigsModel({
    this.createdAt,
    this.id,
    this.img,
    this.status,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('img', img)
      ..put('status', status)
      ..put('type', type)
      ..put('updatedAt', updatedAt);
  }

  MineTabconfigsModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    img = json.asString('img');
    status = json.asBool('status');
    type = json.asInt('type');
    updatedAt = json.asString('updatedAt');
  }

  static MineTabconfigsModel toBean(Map<String, dynamic> json) =>
      MineTabconfigsModel.fromJson(json);
}
