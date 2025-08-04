import 'package:json2dart_safe/json2dart.dart';

class PointsRedemptionModel {
  int? integral;
  List<PrizeList>? prizeList;

  PointsRedemptionModel({
    this.integral,
    this.prizeList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('integral', integral)
      ..put('prizeList', prizeList?.map((v) => v.toJson()).toList());
  }

  PointsRedemptionModel.fromJson(Map<String, dynamic> json) {
    integral = json.asInt('integral');
    prizeList = json.asList<PrizeList>(
        'prizeList', (v) => PrizeList.fromJson(Map<String, dynamic>.from(v)));
  }

  static PointsRedemptionModel toBean(Map<String, dynamic> json) =>
      PointsRedemptionModel.fromJson(json);
}

class PrizeList {
  String? desc;
  String? image;
  int? needIntegral;
  int? prizeId;
  String? prizeName;
  int? prizeType;
  int? sendNum;

  PrizeList({
    this.desc,
    this.image,
    this.needIntegral,
    this.prizeId,
    this.prizeName,
    this.prizeType,
    this.sendNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('desc', desc)
      ..put('image', image)
      ..put('needIntegral', needIntegral)
      ..put('prizeId', prizeId)
      ..put('prizeName', prizeName)
      ..put('prizeType', prizeType)
      ..put('sendNum', sendNum);
  }

  PrizeList.fromJson(Map<String, dynamic> json) {
    desc = json.asString('desc');
    image = json.asString('image');
    needIntegral = json.asInt('needIntegral');
    prizeId = json.asInt('prizeId');
    prizeName = json.asString('prizeName');
    prizeType = json.asInt('prizeType');
    sendNum = json.asInt('sendNum');
  }
}
