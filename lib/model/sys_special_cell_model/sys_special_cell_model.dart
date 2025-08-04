import 'package:json2dart_safe/json2dart.dart';

class SysSpecialCellModel {
  String? icon;
  String? id;
  int? jumpType;
  String? link;
  String? name;

  SysSpecialCellModel({
    this.icon,
    this.id,
    this.jumpType,
    this.link,
    this.name,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('icon', icon)
      ..put('id', id)
      ..put('jumpType', jumpType)
      ..put('link', link)
      ..put('name', name);
  }

  SysSpecialCellModel.fromJson(Map<String, dynamic> json) {
    icon = json.asString('icon');
    id = json.asString('id');
    jumpType = json.asInt('jumpType');
    link = json.asString('link');
    name = json.asString('name');
  }

  static SysSpecialCellModel toBean(Map<String, dynamic> json) =>
      SysSpecialCellModel.fromJson(json);
}
