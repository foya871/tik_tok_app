import 'package:json2dart_safe/json2dart.dart';

class ChoiceCardModel {
  int? choiceCardId;
  String? choiceCardName;
  String? createdAt;
  int? days;
  String? icon;
  String? id;
  int? sortNum;
  String? updatedAt;
  double? price;

  ChoiceCardModel(
      {this.choiceCardId,
      this.choiceCardName,
      this.createdAt,
      this.days,
      this.icon,
      this.id,
      this.sortNum,
      this.updatedAt,
      this.price});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('choiceCardId', choiceCardId)
      ..put('choiceCardName', choiceCardName)
      ..put('createdAt', createdAt)
      ..put('days', days)
      ..put('icon', icon)
      ..put('id', id)
      ..put('price', price)
      ..put('sortNum', sortNum)
      ..put('updatedAt', updatedAt);
  }

  ChoiceCardModel.fromJson(Map<dynamic, dynamic> json) {
    choiceCardId = json.asInt('choiceCardId');
    choiceCardName = json.asString('choiceCardName');
    createdAt = json.asString('createdAt');
    days = json.asInt('days');
    icon = json.asString('icon');
    id = json.asString('id');
    sortNum = json.asInt('sortNum');
    price = json.asDouble('price');
    updatedAt = json.asString('updatedAt');
  }

  static ChoiceCardModel toBean(Map<String, dynamic> json) =>
      ChoiceCardModel.fromJson(json);
}
