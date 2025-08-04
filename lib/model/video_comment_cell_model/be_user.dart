import 'package:json2dart_safe/json2dart.dart';

class BeUser {
  String? logo;
  String? nickName;
  int? userId;
  int? vipType;

  BeUser({
    this.logo,
    this.nickName,
    this.userId,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId)
      ..put('vipType', vipType);
  }

  BeUser.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    vipType = json.asInt('vipType');
  }

  static BeUser toBean(Map<String, dynamic> json) => BeUser.fromJson(json);
}
