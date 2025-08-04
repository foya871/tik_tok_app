import 'package:json2dart_safe/json2dart.dart';

class GoldCoinExchangedCellModel {
  int? cardId;
  String? cardName;
  int? type;
  int? price;
  int? times;
  double? discount;
  String? desc;
  String? img;
  int? remainingTimes;
  dynamic createdAt;
  bool? showFace;

  GoldCoinExchangedCellModel({
    this.cardId,
    this.cardName,
    this.type,
    this.price,
    this.times,
    this.discount,
    this.desc,
    this.img,
    this.remainingTimes,
    this.createdAt,
    this.showFace,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardId', cardId)
      ..put('cardName', cardName)
      ..put('type', type)
      ..put('price', price)
      ..put('times', times)
      ..put('discount', discount)
      ..put('desc', desc)
      ..put('img', img)
      ..put('remainingTimes', remainingTimes)
      ..put('createdAt', createdAt)
      ..put('showFace', showFace);
  }

  GoldCoinExchangedCellModel.fromJson(Map<String, dynamic> json) {
    cardId = json.asInt('cardId');
    cardName = json.asString('cardName');
    type = json.asInt('type');
    price = json.asInt('price');
    times = json.asInt('times');
    discount = json.asDouble('discount');
    desc = json.asString('desc');
    img = json.asString('img');
    remainingTimes = json.asInt('remainingTimes');
    createdAt = json['createdAt'];
    showFace = json.asBool('showFace');
  }

  static GoldCoinExchangedCellModel toBean(Map<String, dynamic> json) =>
      GoldCoinExchangedCellModel.fromJson(json);
}
