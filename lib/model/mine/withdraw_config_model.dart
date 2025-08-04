import 'package:json2dart_safe/json2dart.dart';

class WithdrawConfigModel {
  double? balaRate;
  double? goldRate;
  double? maxQuota;
  double? minQuota;
  int? payType;

  WithdrawConfigModel({
    this.balaRate,
    this.goldRate,
    this.maxQuota,
    this.minQuota,
    this.payType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('balaRate', balaRate)
      ..put('goldRate', goldRate)
      ..put('maxQuota', maxQuota)
      ..put('minQuota', minQuota)
      ..put('payType', payType);
  }

  WithdrawConfigModel.fromJson(Map<String, dynamic> json) {
    balaRate = json.asDouble('balaRate');
    goldRate = json.asDouble('goldRate');
    maxQuota = json.asDouble('maxQuota');
    minQuota = json.asDouble('minQuota');
    payType = json.asInt('payType');
  }

  static WithdrawConfigModel toBean(Map<String, dynamic> json) =>
      WithdrawConfigModel.fromJson(json);
}
