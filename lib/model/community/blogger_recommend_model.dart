import 'package:json2dart_safe/json2dart.dart';

class BloggerRecommendModel {
  String? logo;
  String? nickName;
  int? userId;
  int? workNum; //作品数
  int? bu; //粉丝数
  int? gold;
  int? rewardUserId;
  bool? attention;

  BloggerRecommendModel({
    this.logo,
    this.nickName,
    this.userId,
    this.workNum,
    this.bu,
    this.gold,
    this.rewardUserId,
    this.attention,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId)
      ..put('workNum', workNum)
      ..put('bu', bu)
      ..put('gold', gold)
      ..put('rewardUserId', rewardUserId)
      ..put('attention', attention);
  }

  BloggerRecommendModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    workNum = json.asInt('workNum');
    bu = json.asInt('bu');
    gold = json.asInt('gold');
    rewardUserId = json.asInt('rewardUserId');
    attention = json.asBool('attention');
  }

  static BloggerRecommendModel toBean(dynamic json) =>
      BloggerRecommendModel.fromJson(json);
}
