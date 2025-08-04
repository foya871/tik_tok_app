import 'package:json2dart_safe/json2dart.dart';

class CommodityModel {
  String? commodityDesc;
  int? commodityId;
  Creator? creator;
  String? expiredVip;
  String? expressNumber;
  List<String>? images;
  int? level;
  double? price;
  int? saleNum;
  int? type;
  int? upLevel;

  CommodityModel({
    this.commodityDesc,
    this.commodityId,
    this.creator,
    this.expiredVip,
    this.expressNumber,
    this.images,
    this.level,
    this.price,
    this.saleNum,
    this.type,
    this.upLevel,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('commodityDesc', commodityDesc)
      ..put('commodityId', commodityId)
      ..put('creator', creator?.toJson())
      ..put('expiredVip', expiredVip)
      ..put('expressNumber', expressNumber)
      ..put('images', images)
      ..put('level', level)
      ..put('price', price)
      ..put('saleNum', saleNum)
      ..put('type', type)
      ..put('upLevel', upLevel);
  }

  CommodityModel.fromJson(Map<String, dynamic> json) {
    commodityDesc = json.asString('commodityDesc');
    commodityId = json.asInt('commodityId');
    creator = json.asBean('creator', (v) => Creator.fromJson(v));
    expiredVip = json.asString('expiredVip');
    expressNumber = json.asString('expressNumber');
    images = json.asList<String>('images', null);
    level = json.asInt('level');
    price = json.asDouble('price');
    saleNum = json.asInt('saleNum');
    type = json.asInt('type');
    upLevel = json.asInt('upLevel');
  }

  static CommodityModel toBean(Map<String, dynamic> json) =>
      CommodityModel.fromJson(json);
}

class Creator {
  String? logo;
  String? nickName;
  int? userId;
  int? vipType;

  Creator({
    this.logo,
    this.nickName,
    this.userId,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId)
      ..put('vipType', vipType);
  }

  Creator.fromJson(Map<dynamic, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    vipType = json.asInt('vipType');
  }
}
