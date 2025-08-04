import 'package:json2dart_safe/json2dart.dart';

class PointsDetailModel {
  String? id;
  int? userId;
  int? type;
  String? taskCode;
  String? rewardName;
  String? rewardTime;
  List<GiftList>? giftList;
  String? createdAt;
  String? updatedAt;

  PointsDetailModel({
    this.id,
    this.userId,
    this.type,
    this.taskCode,
    this.rewardName,
    this.rewardTime,
    this.giftList,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('userId', this.userId)
      ..put('type', this.type)
      ..put('taskCode', this.taskCode)
      ..put('rewardName', this.rewardName)
      ..put('rewardTime', this.rewardTime)
      ..put('giftList', this.giftList?.map((v) => v.toJson()).toList())
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  PointsDetailModel.fromJson(Map<dynamic, dynamic> json) {
    this.id = json.asString('id');
    this.userId = json.asInt('userId');
    this.type = json.asInt('type');
    this.taskCode = json.asString('taskCode');
    this.rewardName = json.asString('rewardName');
    this.rewardTime = json.asString('rewardTime');
    this.giftList =
        json.asList<GiftList>('giftList', (v) => GiftList.fromJson(v));
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static PointsDetailModel toBean(Map<String, dynamic> json) =>
      PointsDetailModel.fromJson(json);
}

class GiftList {
  int? type;
  String? giftId;
  int? giftNum;
  String? giftName;
  String? giftImg;

  GiftList({
    this.type,
    this.giftId,
    this.giftNum,
    this.giftName,
    this.giftImg,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('type', this.type)
      ..put('giftId', this.giftId)
      ..put('giftNum', this.giftNum)
      ..put('giftName', this.giftName)
      ..put('giftImg', this.giftImg);
  }

  GiftList.fromJson(Map<dynamic, dynamic> json) {
    this.type = json.asInt('type');
    this.giftId = json.asString('giftId');
    this.giftNum = json.asInt('giftNum');
    this.giftName = json.asString('giftName');
    this.giftImg = json.asString('giftImg');
  }
}
