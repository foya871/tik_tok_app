import 'package:json2dart_safe/json2dart.dart';

import 'station.dart';

class SysPartnerModel {
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  String? icon;
  String? link;
  dynamic innerLink;
  dynamic apkLink;
  int? sortNum;
  bool? isOpen;
  List<Station>? stations;
  int? labelType;
  int? clickNum;
  DateTime? startTime;
  DateTime? stopTime;
  int? type;
  dynamic remove;

  SysPartnerModel({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.icon,
    this.link,
    this.innerLink,
    this.apkLink,
    this.sortNum,
    this.isOpen,
    this.stations,
    this.labelType,
    this.clickNum,
    this.startTime,
    this.stopTime,
    this.type,
    this.remove,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('name', name)
      ..put('icon', icon)
      ..put('link', link)
      ..put('innerLink', innerLink)
      ..put('apkLink', apkLink)
      ..put('sortNum', sortNum)
      ..put('isOpen', isOpen)
      ..put('stations', stations?.map((e) => e.toJson()).toList())
      ..put('labelType', labelType)
      ..put('clickNum', clickNum)
      ..put('startTime', startTime?.toIso8601String())
      ..put('stopTime', stopTime?.toIso8601String())
      ..put('type', type)
      ..put('remove', remove);
  }

  SysPartnerModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    name = json.asString('name');
    icon = json.asString('icon');
    link = json.asString('link');
    innerLink = json['innerLink'];
    apkLink = json['apkLink'];
    sortNum = json.asInt('sortNum');
    isOpen = json.asBool('isOpen');
    stations =
        json.asList('stations')?.map((e) => Station.fromJson(e)).toList();
    labelType = json.asInt('labelType');
    clickNum = json.asInt('clickNum');
    final startTimeStr = json.asString('startTime');
    startTime = startTimeStr != null ? DateTime.tryParse(startTimeStr) : null;
    final stopTimeStr = json.asString('stopTime');
    stopTime = stopTimeStr != null ? DateTime.tryParse(stopTimeStr) : null;
    type = json.asInt('type');
    remove = json['remove'];
  }

  static SysPartnerModel toBean(Map<String, dynamic> json) =>
      SysPartnerModel.fromJson(json);
}
