import 'package:json2dart_safe/json2dart.dart';

class EaringsDetaillsModel {
  int? amount;
  String? createdAt;
  String? nickName;

  EaringsDetaillsModel({
    this.amount,
    this.createdAt,
    this.nickName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('amount', amount)
      ..put('createdAt', createdAt)
      ..put('nickName', nickName);
  }

  EaringsDetaillsModel.fromJson(Map<String, dynamic> json) {
    amount = json.asInt('amount');
    createdAt = json.asString('createdAt');
    nickName = json.asString('nickName');
  }

  static EaringsDetaillsModel toBean(Map<String, dynamic> json) =>
      EaringsDetaillsModel.fromJson(json);
}
