import 'package:json2dart_safe/json2dart.dart';

class Creator {
  String? logo;
  String? nickName;
  int? userId;
  int? vipType;

  Creator({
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

  Creator.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    vipType = json.asInt('vipType');
  }

  static Creator toBean(Map<String, dynamic> json) => Creator.fromJson(json);
}
