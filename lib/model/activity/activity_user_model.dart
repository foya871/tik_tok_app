import 'package:json2dart_safe/json2dart.dart';

class ActivityUserModel {
  bool? isAttention;
  int? joinNum;
  String? logo;
  String? nickName;
  String? registerTime;
  int? userId;

  ActivityUserModel({
    this.isAttention,
    this.joinNum,
    this.logo,
    this.nickName,
    this.registerTime,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('isAttention', isAttention)
      ..put('joinNum', joinNum)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('registerTime', registerTime)
      ..put('userId', userId);
  }

  ActivityUserModel.fromJson(Map<dynamic, dynamic> json) {
    isAttention = json.asBool('isAttention');
    joinNum = json.asInt('joinNum');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    registerTime = json.asString('registerTime');
    userId = json.asInt('userId');
  }

  static ActivityUserModel toBean(Map<String, dynamic> json) =>
      ActivityUserModel.fromJson(json);
}
