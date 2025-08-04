import 'package:json2dart_safe/json2dart.dart';

class SystemNoticeModel {
  String? title;
  int? consumerUserId;
  String? content;
  String? createdAt;
  int? gold;
  int? informationType;
  String? msgActionDesc;
  int? producerIdentity;
  String? producerLogo;
  String? producerName;
  int? producerUserId;
  int? ticketType;
  String? updatedAt;

  SystemNoticeModel({
    this.consumerUserId,
    this.content,
    this.createdAt,
    this.gold,
    this.informationType,
    this.msgActionDesc,
    this.producerIdentity,
    this.producerLogo,
    this.producerName,
    this.producerUserId,
    this.ticketType,
    this.updatedAt,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('title', title)
      ..put('consumerUserId', consumerUserId)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('gold', gold)
      ..put('informationType', informationType)
      ..put('msgActionDesc', msgActionDesc)
      ..put('producerIdentity', producerIdentity)
      ..put('producerLogo', producerLogo)
      ..put('producerName', producerName)
      ..put('producerUserId', producerUserId)
      ..put('ticketType', ticketType)
      ..put('updatedAt', updatedAt);
  }

  SystemNoticeModel.fromJson(Map<String, dynamic> json) {
    consumerUserId = json.asInt('consumerUserId');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    gold = json.asInt('gold');
    informationType = json.asInt('informationType');
    msgActionDesc = json.asString('msgActionDesc');
    producerIdentity = json.asInt('producerIdentity');
    producerLogo = json.asString('producerLogo');
    producerName = json.asString('producerName');
    producerUserId = json.asInt('producerUserId');
    ticketType = json.asInt('ticketType');
    updatedAt = json.asString('updatedAt');
    title = json.asString('title');
  }

  static SystemNoticeModel toBean(Map<String, dynamic> json) =>
      SystemNoticeModel.fromJson(json);
}
