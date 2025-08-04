import 'package:json2dart_safe/json2dart.dart';

class CommodityModel {
  int? commodityId;
  String? commodityDesc;
  List<String>? images;
  int? type;
  double? price;
  int? saleNum;
  String? level;
  String? upLevel;
  String? expiredVip;
  Creator? creator;
  String? expressNumber;

  CommodityModel({
    this.commodityId,
    this.commodityDesc,
    this.images,
    this.type,
    this.price,
    this.saleNum,
    this.level,
    this.upLevel,
    this.expiredVip,
    this.creator,
    this.expressNumber,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('commodityId', commodityId)
      ..put('commodityDesc', commodityDesc)
      ..put('images', images)
      ..put('type', type)
      ..put('price', price)
      ..put('saleNum', saleNum)
      ..put('level', level)
      ..put('upLevel', upLevel)
      ..put('expiredVip', expiredVip)
      ..put('creator', creator?.toJson())
      ..put('expressNumber', expressNumber);
  }

  CommodityModel.fromJson(Map<String, dynamic> json) {
    commodityId = json.asInt('commodityId');
    commodityDesc = json.asString('commodityDesc');
    images = json.asList<String>('images', null);
    type = json.asInt('type');
    price = json.asDouble('price');
    saleNum = json.asInt('saleNum');
    level = json.asString('level');
    upLevel = json.asString('upLevel');
    expiredVip = json.asString('expiredVip');
    creator = json.asBean(
        'creator', (v) => Creator.fromJson(v as Map<String, dynamic>));
    expressNumber = json.asString('expressNumber');
  }

  static CommodityModel toBean(Map<String, dynamic> json) =>
      CommodityModel.fromJson(json);
}

class Creator {
  int? userId;
  String? nickName;
  String? logo;
  int? vipType;

  Creator({
    this.userId,
    this.nickName,
    this.logo,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('vipType', vipType);
  }

  Creator.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    vipType = json.asInt('vipType');
  }
}
