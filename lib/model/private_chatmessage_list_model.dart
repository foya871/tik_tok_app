import 'package:tik_tok_app/model/chat_message_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class PrivateChatmessageListModel {
  bool? attention;
  List<ChatMessageModel>? data;
  String? domain;

  PrivateChatmessageListModel({
    this.attention,
    this.data,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('attention', attention)
      ..put('data', data?.map((v) => v.toJson()).toList())
      ..put('domain', domain);
  }

  PrivateChatmessageListModel.fromJson(Map<String, dynamic> json) {
    attention = json.asBool('attention');
    data = json.asList<ChatMessageModel>(
        'data', (v) => ChatMessageModel.fromJson(Map<String, dynamic>.from(v)));
    domain = json.asString('domain');
  }

  static PrivateChatmessageListModel toBean(Map<String, dynamic> json) =>
      PrivateChatmessageListModel.fromJson(json);
}
