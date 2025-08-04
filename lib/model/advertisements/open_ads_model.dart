import 'package:json2dart_safe/json2dart.dart';

class OpenAdsModel {
  List<AdList>? adList;
  String? domain;
  List<AdList>? hadList;

  OpenAdsModel({
    adList,
    domain,
    hadList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('adList', adList?.map((v) => v.toJson()).toList())
      ..put('domain', domain)
      ..put('hadList', hadList?.map((v) => v.toJson()).toList());
  }

  OpenAdsModel.fromJson(Map<String, dynamic> json) {
    adList = json.asList<AdList>(
        'adList', (v) => AdList.fromJson(Map<String, dynamic>.from(v)));
    domain = json.asString('domain');
    hadList = json.asList<AdList>(
        'hadList', (v) => AdList.fromJson(Map<String, dynamic>.from(v)));
  }

  static OpenAdsModel toBean(Map<String, dynamic> json) =>
      OpenAdsModel.fromJson(json);
}

class Stations {
  Map<String, dynamic> toJson() {
    return <String, dynamic>{};
  }

  Stations.fromJson(Map<String, dynamic> json) {}
}

class AdList {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  String? icon;
  String? link;
  String? innerLink;
  String? apkLink;
  int? sortNum;
  bool? isOpen;
  int? labelType;
  int? clickNum;
  String? startTime;
  String? stopTime;
  int? type;
  String? remove;

  AdList({
    id,
    createdAt,
    updatedAt,
    name,
    icon,
    link,
    innerLink,
    apkLink,
    sortNum,
    isOpen,
    stations,
    labelType,
    clickNum,
    startTime,
    stopTime,
    type,
    remove,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', id)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt)
      ..put('name', name)
      ..put('icon', icon)
      ..put('link', link)
      ..put('innerLink', innerLink)
      ..put('apkLink', apkLink)
      ..put('sortNum', sortNum)
      ..put('isOpen', isOpen)
      ..put('labelType', labelType)
      ..put('clickNum', clickNum)
      ..put('startTime', startTime)
      ..put('stopTime', stopTime)
      ..put('type', type)
      ..put('remove', remove);
  }

  AdList.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
    name = json.asString('name');
    icon = json.asString('icon');
    link = json.asString('link');
    innerLink = json.asString('innerLink');
    apkLink = json.asString('apkLink');
    sortNum = json.asInt('sortNum');
    isOpen = json.asBool('isOpen');
    labelType = json.asInt('labelType');
    clickNum = json.asInt('clickNum');
    startTime = json.asString('startTime');
    stopTime = json.asString('stopTime');
    type = json.asInt('type');
    remove = json.asString('remove');
  }
}
