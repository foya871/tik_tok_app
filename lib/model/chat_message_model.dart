import 'package:json2dart_safe/json2dart.dart';

class ChatMessageModel {
  String? content;
  String? createdAt;
  List<String>? imgs;
  int? msgId;
  int? msgType;
  String? sendLogo;
  String? sendNickName;
  int? sendUserId;
  int? vipType;
  bool? showDate;

  ChatMessageModel({
    this.content,
    this.createdAt,
    this.imgs,
    this.msgId,
    this.msgType,
    this.sendLogo,
    this.sendNickName,
    this.sendUserId,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('imgs', imgs)
      ..put('msgId', msgId)
      ..put('msgType', msgType)
      ..put('sendLogo', sendLogo)
      ..put('sendNickName', sendNickName)
      ..put('sendUserId', sendUserId)
      ..put('vipType', vipType)
      ..put('showDate', showDate);
  }

  ChatMessageModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    imgs = json.asList<String>('imgs', null);
    msgId = json.asInt('msgId');
    msgType = json.asInt('msgType');
    sendLogo = json.asString('sendLogo');
    sendNickName = json.asString('sendNickName');
    sendUserId = json.asInt('sendUserId');
    vipType = json.asInt('vipType');
    showDate = json.asBool('showDate');
  }

  static ChatMessageModel toBean(Map<String, dynamic> json) =>
      ChatMessageModel.fromJson(json);
}
