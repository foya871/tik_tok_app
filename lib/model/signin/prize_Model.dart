import 'package:json2dart_safe/json2dart.dart';

class PrizeModel {
  String? bonusImage;
  String? createdAt;
  String? giftId;
  String? id;
  int? redemptionIntegral;
  String? redemptionName;
  int? redemptionNum;
  int? redemptionType;
  int? status;
  String? updatedAt;

  PrizeModel({
    this.bonusImage,
    this.createdAt,
    this.giftId,
    this.id,
    this.redemptionIntegral,
    this.redemptionName,
    this.redemptionNum,
    this.redemptionType,
    this.status,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('bonusImage', this.bonusImage)
      ..put('createdAt', this.createdAt)
      ..put('giftId', this.giftId)
      ..put('id', this.id)
      ..put('redemptionIntegral', this.redemptionIntegral)
      ..put('redemptionName', this.redemptionName)
      ..put('redemptionNum', this.redemptionNum)
      ..put('redemptionType', this.redemptionType)
      ..put('status', this.status)
      ..put('updatedAt', this.updatedAt);
  }

  PrizeModel.fromJson(Map<String, dynamic> json) {
    this.bonusImage = json.asString('bonusImage');
    this.createdAt = json.asString('createdAt');
    this.giftId = json.asString('giftId');
    this.id = json.asString('id');
    this.redemptionIntegral = json.asInt('redemptionIntegral');
    this.redemptionName = json.asString('redemptionName');
    this.redemptionNum = json.asInt('redemptionNum');
    this.redemptionType = json.asInt('redemptionType');
    this.status = json.asInt('status');
    this.updatedAt = json.asString('updatedAt');
  }

  static PrizeModel toBean(Map<String, dynamic> json) =>
      PrizeModel.fromJson(json);
}
