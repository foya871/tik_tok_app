import 'package:json2dart_safe/json2dart.dart';

class CreatorModel {
  int? userId;
  String? nickName;
  String? logo;
  int? vipType;

  CreatorModel({
    this.userId,
    this.nickName,
    this.logo,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('vipType', vipType);
  }

  CreatorModel.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    vipType = json.asInt('vipType');
  }

  static CreatorModel toBean(dynamic json) => CreatorModel.fromJson(json);
}
