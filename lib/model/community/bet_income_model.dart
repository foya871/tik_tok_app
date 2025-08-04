import 'package:json2dart_safe/json2dart.dart';

class BetIncomeModel {
  String? logo;
  String? nickName;
  int? betType; //下注类型：1-金币 2-VIP 3-观影券
  int? win; //是否中奖：0-未开奖 1-中奖 2-未中奖
  double? winNum; //中奖金额
  int? betPrice; //下注金额：金币/VIP天数/观影券
  int? userId;

  BetIncomeModel({
    this.logo,
    this.nickName,
    this.betType,
    this.win,
    this.winNum,
    this.betPrice,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('betType', betType)
      ..put('win', win)
      ..put('winNum', winNum)
      ..put('betPrice', betPrice)
      ..put('userId', userId);
  }

  BetIncomeModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    betType = json.asInt('betType');
    win = json.asInt('win');
    winNum = json.asDouble('winNum');
    betPrice = json.asInt('betPrice');
    userId = json.asInt('userId');
  }

  static BetIncomeModel toBean(dynamic json) => BetIncomeModel.fromJson(json);
}
