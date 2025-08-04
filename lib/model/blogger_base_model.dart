import 'package:json2dart_safe/json2dart.dart';

class BloggerBaseModel {
  int? userId;
  String? nickName;
  String? logo;
  String? cityName;
  String? distance;
  bool? online;
  String? longitude;
  String? latitude;

  int? chatVipType;

  BloggerBaseModel(
      {this.userId,
      this.nickName,
      this.logo,
      this.cityName,
      this.distance,
      this.online,
      this.longitude,
      this.latitude,
      this.chatVipType});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('cityName', cityName)
      ..put('distance', distance)
      ..put('online', online)
      ..put('longitude', longitude)
      ..put('latitude', latitude)
      ..put('vipType', chatVipType);
  }

  BloggerBaseModel.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    cityName = json.asString('cityName');
    distance = json.asString('distance');
    online = json.asBool('online');
    longitude = json.asString('longitude');
    latitude = json.asString('latitude');
    chatVipType = json.asInt("chatVipType");
  }

  static BloggerBaseModel toBean(Map<String, dynamic> json) =>
      BloggerBaseModel.fromJson(json);
}
