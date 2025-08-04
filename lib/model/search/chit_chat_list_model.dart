import 'package:json2dart_safe/json2dart.dart';

class ChitChatListModel {
  int? maximumNum;
  bool? official;
  int? roomId;
  String? roomLogo;
  String? roomName;
  String? newMessage;
  int? roomTotalNum;
  int? userId;

  ChitChatListModel({
    this.maximumNum,
    this.official,
    this.roomId,
    this.roomLogo,
    this.roomName,
    this.newMessage,
    this.roomTotalNum,
    this.userId,
  });

  ChitChatListModel.add(String this.roomLogo);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('maximumNum', this.maximumNum)
      ..put('official', this.official)
      ..put('roomId', this.roomId)
      ..put('roomLogo', this.roomLogo)
      ..put('roomName', this.roomName)
      ..put('roomTotalNum', this.roomTotalNum)
      ..put('newMessage', this.newMessage)
      ..put('userId', this.userId);
  }

  ChitChatListModel.fromJson(Map<String, dynamic> json) {
    this.maximumNum = json.asInt('maximumNum');
    this.official = json.asBool('official');
    this.roomId = json.asInt('roomId');
    this.roomLogo = json.asString('roomLogo');
    this.newMessage = json.asString('newMessage');
    this.roomName = json.asString('roomName');
    this.roomTotalNum = json.asInt('roomTotalNum');
    this.userId = json.asInt('userId');
  }

  static ChitChatListModel toBean(Map<String, dynamic> json) =>
      ChitChatListModel.fromJson(json);
}
