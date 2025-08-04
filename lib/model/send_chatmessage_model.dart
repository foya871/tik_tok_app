import 'package:json2dart_safe/json2dart.dart';

class SendChatmessageModel {
  String? content;
  List<String>? imgs;
  int? toUserId;
  int? roomId;

  SendChatmessageModel({
    this.content,
    this.imgs,
    this.toUserId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('imgs', imgs)
      ..put('toUserId', toUserId)
      ..put('roomId', roomId);
  }

  SendChatmessageModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    imgs = json.asList<String>('imgs', null);
    toUserId = json.asInt('toUserId');
    roomId = json.asInt('roomId');
  }

  static SendChatmessageModel toBean(Map<String, dynamic> json) =>
      SendChatmessageModel.fromJson(json);
}
