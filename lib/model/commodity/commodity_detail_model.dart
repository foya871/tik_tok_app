import 'package:json2dart_safe/json2dart.dart';

class CommodityDetail {
  int? level;
  int? upLevel;
  int? vipType;
  String? expiredVip;
  int? releaseVideoNum;
  int? buyVideoNum;
  int? releaseDynamicNum;
  int? buyDynamicNum;
  int? buyChoiceNum;

  CommodityDetail({
    this.level,
    this.upLevel,
    this.vipType,
    this.expiredVip,
    this.releaseVideoNum,
    this.buyVideoNum,
    this.releaseDynamicNum,
    this.buyDynamicNum,
    this.buyChoiceNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('level', level)
      ..put('upLevel', upLevel)
      ..put('vipType', vipType)
      ..put('expiredVip', expiredVip)
      ..put('releaseVideoNum', releaseVideoNum)
      ..put('buyVideoNum', buyVideoNum)
      ..put('releaseDynamicNum', releaseDynamicNum)
      ..put('buyDynamicNum', buyDynamicNum)
      ..put('buyChoiceNum', buyChoiceNum);
  }

  CommodityDetail.fromJson(Map<String, dynamic> json) {
    level = json.asInt('level');
    upLevel = json.asInt('upLevel');
    vipType = json.asInt('vipType');
    expiredVip = json.asString('expiredVip');
    releaseVideoNum = json.asInt('releaseVideoNum');
    buyVideoNum = json.asInt('buyVideoNum');
    releaseDynamicNum = json.asInt('releaseDynamicNum');
    buyDynamicNum = json.asInt('buyDynamicNum');
    buyChoiceNum = json.asInt('buyChoiceNum');
  }

  static CommodityDetail toBean(Map<String, dynamic> json) =>
      CommodityDetail.fromJson(json);
}
