import 'package:json2dart_safe/json2dart.dart';

class CommunityActivityModel {
  String? id;
  int? actId;
  String? actTitle;
  String? actSubTitle;
  String? actScope;
  String? actStartAt;
  String? actEndAt;
  int? jumpType;
  String? actUrl;
  String? coverPicture;
  String? altPicture;
  String? actInitiator;
  String? actRule;
  String? actReward;
  String? actRemark;
  int? status;
  int? type;
  int? weight;
  String? remove;
  String? createdAt;
  String? updatedAt;
  int? activityStatus;
  String? distanceEndDay;

  CommunityActivityModel({
    this.id,
    this.actId,
    this.actTitle,
    this.actSubTitle,
    this.actScope,
    this.actStartAt,
    this.actEndAt,
    this.jumpType,
    this.actUrl,
    this.coverPicture,
    this.altPicture,
    this.actInitiator,
    this.actRule,
    this.actReward,
    this.actRemark,
    this.status,
    this.type,
    this.weight,
    this.remove,
    this.createdAt,
    this.updatedAt,
    this.activityStatus,
    this.distanceEndDay,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('actId', actId)
      ..put('actTitle', actTitle)
      ..put('actSubTitle', actSubTitle)
      ..put('actScope', actScope)
      ..put('actStartAt', actStartAt)
      ..put('actEndAt', actEndAt)
      ..put('jumpType', jumpType)
      ..put('actUrl', actUrl)
      ..put('coverPicture', coverPicture)
      ..put('altPicture', altPicture)
      ..put('actInitiator', actInitiator)
      ..put('actRule', actRule)
      ..put('actReward', actReward)
      ..put('actRemark', actRemark)
      ..put('status', status)
      ..put('type', type)
      ..put('weight', weight)
      ..put('remove', remove)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt)
      ..put('activityStatus', activityStatus)
      ..put('distanceEndDay', distanceEndDay);
  }

  CommunityActivityModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    actId = json.asInt('actId');
    actTitle = json.asString('actTitle');
    actSubTitle = json.asString('actSubTitle');
    actScope = json.asString('actScope');
    actStartAt = json.asString('actStartAt');
    actEndAt = json.asString('actEndAt');
    jumpType = json.asInt('jumpType');
    actUrl = json.asString('actUrl');
    coverPicture = json.asString('coverPicture');
    altPicture = json.asString('altPicture');
    actInitiator = json.asString('actInitiator');
    actRule = json.asString('actRule');
    actReward = json.asString('actReward');
    actRemark = json.asString('actRemark');
    status = json.asInt('status');
    type = json.asInt('type');
    weight = json.asInt('weight');
    remove = json.asString('remove');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
    activityStatus = json.asInt('activityStatus');
    distanceEndDay = json.asString('distanceEndDay');
  }

  static CommunityActivityModel toBean(Map<String, dynamic> json) =>
      CommunityActivityModel.fromJson(json);
}
