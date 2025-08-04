import 'package:json2dart_safe/json2dart.dart';

class GoodsCardCellModel {
  int? cardId;
  String? cardName;
  String? desc;
  int? discount;
  bool? exchanged;
  String? img;
  int? price;
  int? remainingTimes;
  bool? showFace;
  int? sortNum;
  int? times;
  int? type;

  GoodsCardCellModel({
    this.cardId,
    this.cardName,
    this.desc,
    this.discount,
    this.exchanged,
    this.img,
    this.price,
    this.remainingTimes,
    this.showFace,
    this.sortNum,
    this.times,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardId', cardId)
      ..put('cardName', cardName)
      ..put('desc', desc)
      ..put('discount', discount)
      ..put('exchanged', exchanged)
      ..put('img', img)
      ..put('price', price)
      ..put('remainingTimes', remainingTimes)
      ..put('showFace', showFace)
      ..put('sortNum', sortNum)
      ..put('times', times)
      ..put('type', type);
  }

  GoodsCardCellModel.fromJson(Map<String, dynamic> json) {
    cardId = json.asInt('cardId');
    cardName = json.asString('cardName');
    desc = json.asString('desc');
    discount = json.asInt('discount');
    exchanged = json.asBool('exchanged');
    img = json.asString('img');
    price = json.asInt('price');
    remainingTimes = json.asInt('remainingTimes');
    showFace = json.asBool('showFace');
    sortNum = json.asInt('sortNum');
    times = json.asInt('times');
    type = json.asInt('type');
  }

  static GoodsCardCellModel toBean(Map<String, dynamic> json) =>
      GoodsCardCellModel.fromJson(json);
}
