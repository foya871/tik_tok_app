import 'package:json2dart_safe/json2dart.dart';

class ChatListMessageModel {
  String? logo;
  String? newMessage;
  String? newMessageDate;
  String? nickName;
  int? noReadNum;
  int? userId;

  ChatListMessageModel({
    this.logo,
    this.newMessage,
    this.newMessageDate,
    this.nickName,
    this.noReadNum,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('newMessage', newMessage)
      ..put('newMessageDate', newMessageDate)
      ..put('nickName', nickName)
      ..put('noReadNum', noReadNum)
      ..put('userId', userId);
  }

  ChatListMessageModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    newMessage = json.asString('newMessage');
    newMessageDate = json.asString('newMessageDate');
    nickName = json.asString('nickName');
    noReadNum = json.asInt('noReadNum');
    userId = json.asInt('userId');
  }

  static ChatListMessageModel toBean(Map<String, dynamic> json) =>
      ChatListMessageModel.fromJson(json);
}
