import 'package:json2dart_safe/json2dart.dart';

class RechCellModel {
  DateTime? createdAt;
  int? currencyType;
  int? freeGoldNum;
  int? money;
  int? payType;
  int? purType;
  String? remark;
  String? title;
  int? tnumber;
  String? tradeNo;
  DateTime? updatedAt;
  int? userId;
  int? vipNumber;

  RechCellModel({
    this.createdAt,
    this.currencyType,
    this.freeGoldNum,
    this.money,
    this.payType,
    this.purType,
    this.remark,
    this.title,
    this.tnumber,
    this.tradeNo,
    this.updatedAt,
    this.userId,
    this.vipNumber,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('currencyType', currencyType)
      ..put('freeGoldNum', freeGoldNum)
      ..put('money', money)
      ..put('payType', payType)
      ..put('purType', purType)
      ..put('remark', remark)
      ..put('title', title)
      ..put('tnumber', tnumber)
      ..put('tradeNo', tradeNo)
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId)
      ..put('vipNumber', vipNumber);
  }

  RechCellModel.fromJson(Map<String, dynamic> json) {
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    currencyType = json.asInt('currencyType');
    freeGoldNum = json.asInt('freeGoldNum');
    money = json.asInt('money');
    payType = json.asInt('payType');
    purType = json.asInt('purType');
    remark = json.asString('remark');
    title = json.asString('title');
    tnumber = json.asInt('tnumber');
    tradeNo = json.asString('tradeNo');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
    vipNumber = json.asInt('vipNumber');
  }

  static RechCellModel toBean(Map<String, dynamic> json) =>
      RechCellModel.fromJson(json);
}
