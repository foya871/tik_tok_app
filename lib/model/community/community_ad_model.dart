import 'package:json2dart_safe/json2dart.dart';

class CommunityAdModel {
  String? icon;
  String? link;
  String? name;
  String? startTime;
  int? stationId;
  String? stopTime;
  int? jumpType;
  String? id;

  CommunityAdModel({
    this.icon,
    this.link,
    this.name,
    this.startTime,
    this.stationId,
    this.stopTime,
    this.jumpType,
    this.id,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('icon', icon)
      ..put('link', link)
      ..put('name', name)
      ..put('startTime', startTime)
      ..put('stationId', stationId)
      ..put('stopTime', stopTime)
      ..put('jumpType', jumpType)
      ..put('id', id);
  }

  CommunityAdModel.fromJson(Map<String, dynamic> json) {
    icon = json.asString('icon');
    link = json.asString('link');
    name = json.asString('name');
    startTime = json.asString('startTime');
    stationId = json.asInt('stationId');
    stopTime = json.asString('stopTime');
    jumpType = json.asInt('jumpType');
    id = json.asString('id');
  }

  static CommunityAdModel toBean(dynamic json) =>
      CommunityAdModel.fromJson(json);
}
