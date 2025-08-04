import 'package:json2dart_safe/json2dart.dart';

class TranCellModel {
  int? amount;
  int? balanceSurplus;
  String? chCode;
  DateTime? createdAt;
  int? currencyType;
  int? deductAmount;
  String? desc;
  String? device;
  int? giveGold;
  int? goldSurplus;
  bool? isFirstReVip;
  int? mark;
  String? nikeName;
  int? operatorId;
  int? ownerId;
  String? ownerLogo;
  String? ownerNickName;
  int? payType;
  int? productId;
  String? remark;
  String? title;
  String? tradeNo;
  int? tranSource;
  int? tranType;
  DateTime? updatedAt;
  int? userId;
  DateTime? userRegAt;

  TranCellModel({
    this.amount,
    this.balanceSurplus,
    this.chCode,
    this.createdAt,
    this.currencyType,
    this.deductAmount,
    this.desc,
    this.device,
    this.giveGold,
    this.goldSurplus,
    this.isFirstReVip,
    this.mark,
    this.nikeName,
    this.operatorId,
    this.ownerId,
    this.ownerLogo,
    this.ownerNickName,
    this.payType,
    this.productId,
    this.remark,
    this.title,
    this.tradeNo,
    this.tranSource,
    this.tranType,
    this.updatedAt,
    this.userId,
    this.userRegAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('amount', amount)
      ..put('balanceSurplus', balanceSurplus)
      ..put('chCode', chCode)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('currencyType', currencyType)
      ..put('deductAmount', deductAmount)
      ..put('desc', desc)
      ..put('device', device)
      ..put('giveGold', giveGold)
      ..put('goldSurplus', goldSurplus)
      ..put('isFirstReVip', isFirstReVip)
      ..put('mark', mark)
      ..put('nikeName', nikeName)
      ..put('operatorId', operatorId)
      ..put('ownerId', ownerId)
      ..put('ownerLogo', ownerLogo)
      ..put('ownerNickName', ownerNickName)
      ..put('payType', payType)
      ..put('productId', productId)
      ..put('remark', remark)
      ..put('title', title)
      ..put('tradeNo', tradeNo)
      ..put('tranSource', tranSource)
      ..put('tranType', tranType)
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId)
      ..put('userRegAt', userRegAt?.toIso8601String());
  }

  TranCellModel.fromJson(Map<String, dynamic> json) {
    amount = json.asInt('amount');
    balanceSurplus = json.asInt('balanceSurplus');
    chCode = json.asString('chCode');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    currencyType = json.asInt('currencyType');
    deductAmount = json.asInt('deductAmount');
    desc = json.asString('desc');
    device = json.asString('device');
    giveGold = json.asInt('giveGold');
    goldSurplus = json.asInt('goldSurplus');
    isFirstReVip = json.asBool('isFirstReVip');
    mark = json.asInt('mark');
    nikeName = json.asString('nikeName');
    operatorId = json.asInt('operatorId');
    ownerId = json.asInt('ownerId');
    ownerLogo = json.asString('ownerLogo');
    ownerNickName = json.asString('ownerNickName');
    payType = json.asInt('payType');
    productId = json.asInt('productId');
    remark = json.asString('remark');
    title = json.asString('title');
    tradeNo = json.asString('tradeNo');
    tranSource = json.asInt('tranSource');
    tranType = json.asInt('tranType');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
    final userRegAtStr = json.asString('userRegAt');
    userRegAt = userRegAtStr != null ? DateTime.tryParse(userRegAtStr) : null;
  }

  static TranCellModel toBean(Map<String, dynamic> json) =>
      TranCellModel.fromJson(json);
}
