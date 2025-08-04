import 'package:json2dart_safe/json2dart.dart';

class DailyFitModel {
  String? id;
  int? dailyBenefitNum;
  String? dailyBenefitName;
  List<CheckinGiftList>? checkinGiftList;
  int? status;
  int? whetherStatus;
  String? loge;
  String? createdAt;
  String? updatedAt;

  DailyFitModel({
    this.id,
    this.dailyBenefitNum,
    this.dailyBenefitName,
    this.checkinGiftList,
    this.status,
    this.whetherStatus,
    this.loge,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('dailyBenefitNum', this.dailyBenefitNum)
      ..put('dailyBenefitName', this.dailyBenefitName)
      ..put('checkinGiftList',
          this.checkinGiftList?.map((v) => v.toJson()).toList())
      ..put('status', this.status)
      ..put('whetherStatus', this.whetherStatus)
      ..put('loge', this.loge)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  DailyFitModel.fromJson(Map<dynamic, dynamic> json) {
    this.id = json.asString('id');
    this.dailyBenefitNum = json.asInt('dailyBenefitNum');
    this.dailyBenefitName = json.asString('dailyBenefitName');
    this.checkinGiftList = json.asList<CheckinGiftList>(
        'checkinGiftList', (v) => CheckinGiftList.fromJson(v));
    this.status = json.asInt('status');
    this.whetherStatus = json.asInt('whetherStatus');
    this.loge = json.asString('loge');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static DailyFitModel toBean(Map<String, dynamic> json) =>
      DailyFitModel.fromJson(json);
}

class CheckinGiftList {
  int? type;
  String? giftId;
  int? giftNum;
  String? giftName;
  String? giftImg;

  CheckinGiftList({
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

  CheckinGiftList.fromJson(Map<dynamic, dynamic> json) {
    this.type = json.asInt('type');
    this.giftId = json.asString('giftId');
    this.giftNum = json.asInt('giftNum');
    this.giftName = json.asString('giftName');
    this.giftImg = json.asString('giftImg');
  }
}
