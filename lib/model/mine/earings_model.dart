import 'package:json2dart_safe/json2dart.dart';

class EaringsModel {
  String? createdAt;
  String? desc;
  int? gold;
  int? id;
  String? image;
  String? name;

  EaringsModel({
    this.createdAt,
    this.desc,
    this.gold,
    this.id,
    this.image,
    this.name,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('desc', desc)
      ..put('gold', gold)
      ..put('id', id)
      ..put('image', image)
      ..put('name', name);
  }

  EaringsModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    desc = json.asString('desc');
    gold = json.asInt('gold');
    id = json.asInt('id');
    image = json.asString('image');
    name = json.asString('name');
  }

  static EaringsModel toBean(Map<String, dynamic> json) =>
      EaringsModel.fromJson(json);
}
