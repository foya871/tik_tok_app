import 'package:json2dart_safe/json2dart.dart';

class AnnNewsRespModel {
  int? annId;
  String? annJumpUrl;
  int? annPlatform;
  int? annType;
  String? appCenterUrl;
  String? buttonName;
  String? content;
  String? createdAt;
  String? creator;
  String? endTime;
  String? name;
  String? startTime;
  bool? status;
  String? updatedAt;

  AnnNewsRespModel({
    this.annId,
    this.annJumpUrl,
    this.annPlatform,
    this.annType,
    this.appCenterUrl,
    this.buttonName,
    this.content,
    this.createdAt,
    this.creator,
    this.endTime,
    this.name,
    this.startTime,
    this.status,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('annId', annId)
      ..put('annJumpUrl', annJumpUrl)
      ..put('annPlatform', annPlatform)
      ..put('annType', annType)
      ..put('appCenterUrl', appCenterUrl)
      ..put('buttonName', buttonName)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('creator', creator)
      ..put('endTime', endTime)
      ..put('name', name)
      ..put('startTime', startTime)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  AnnNewsRespModel.fromJson(Map<String, dynamic> json) {
    annId = json.asInt('annId');
    annJumpUrl = json.asString('annJumpUrl');
    annPlatform = json.asInt('annPlatform');
    annType = json.asInt('annType');
    appCenterUrl = json.asString('appCenterUrl');
    buttonName = json.asString('buttonName');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    creator = json.asString('creator');
    endTime = json.asString('endTime');
    name = json.asString('name');
    startTime = json.asString('startTime');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }

  static AnnNewsRespModel toBean(Map<String, dynamic> json) =>
      AnnNewsRespModel.fromJson(json);
}
