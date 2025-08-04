import 'package:json2dart_safe/json2dart.dart';

class CommodityClassifyModel {
  String? id;
  String? title;
  int? type;

  CommodityClassifyModel({
    this.id,
    this.title,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('title', title)
      ..put('type', type);
  }

  CommodityClassifyModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    title = json.asString('title');
    type = json.asInt('type');
  }

  static CommodityClassifyModel toBean(Map<String, dynamic> json) =>
      CommodityClassifyModel.fromJson(json);
}
