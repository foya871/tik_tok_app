import 'package:json2dart_safe/json2dart.dart';

class SigninModel {
  bool? checked;
  int? checkinDays;
  List<CheckinResList>? checkinResList;

  SigninModel({
    this.checked,
    this.checkinDays,
    this.checkinResList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('checked', checked)
      ..put('checkinDays', checkinDays)
      ..put('checkinResList', checkinResList?.map((v) => v.toJson()).toList());
  }

  SigninModel.fromJson(Map<String, dynamic> json) {
    checked = json.asBool('checked');
    checkinDays = json.asInt('checkinDays');
    checkinResList = json.asList<CheckinResList>(
        'checkinResList', (v) => CheckinResList.fromJson(v));
  }

  static SigninModel toBean(Map<String, dynamic> json) =>
      SigninModel.fromJson(json);
}

class CheckInGifts {
  String? giftId;
  String? giftImg;
  String? giftName;
  int? giftNum;
  int? type;

  CheckInGifts({
    this.giftId,
    this.giftImg,
    this.giftName,
    this.giftNum,
    this.type,
  });

  Map<dynamic, dynamic> toJson() {
    return <dynamic, dynamic>{}
      ..put('giftId', giftId)
      ..put('giftImg', giftImg)
      ..put('giftName', giftName)
      ..put('giftNum', giftNum)
      ..put('type', type);
  }

  CheckInGifts.fromJson(Map<dynamic, dynamic> json) {
    giftId = json.asString('giftId');
    giftImg = json.asString('giftImg');
    giftName = json.asString('giftName');
    giftNum = json.asInt('giftNum');
    type = json.asInt('type');
  }
}

class CheckinResList {
  List<CheckInGifts>? checkInGifts;
  bool? checked;
  int? checkinNo;
  int? checkinType;
  String? desc;
  String? id;

  CheckinResList({
    this.checkInGifts,
    this.checked,
    this.checkinNo,
    this.checkinType,
    this.desc,
    this.id,
  });

  Map<dynamic, dynamic> toJson() {
    return <dynamic, dynamic>{}
      ..put('checkInGifts', checkInGifts?.map((v) => v.toJson()).toList())
      ..put('checked', checked)
      ..put('checkinNo', checkinNo)
      ..put('checkinType', checkinType)
      ..put('desc', desc)
      ..put('id', id);
  }

  CheckinResList.fromJson(Map<dynamic, dynamic> json) {
    checkInGifts = json.asList<CheckInGifts>(
        'checkInGifts', (v) => CheckInGifts.fromJson(v));
    checked = json.asBool('checked');
    checkinNo = json.asInt('checkinNo');
    checkinType = json.asInt('checkinType');
    desc = json.asString('desc');
    id = json.asString('id');
  }
}
