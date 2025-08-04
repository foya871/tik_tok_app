import 'package:json2dart_safe/json2dart.dart';

class ExchangeModel {
  String? createdAt;
  int? satisfyDays;
  String? satisfyEndTime;
  String? satisfyInfo;
  String? satisfyStartTime;
  int? satisfyType;

  ExchangeModel({
    this.createdAt,
    this.satisfyDays,
    this.satisfyEndTime,
    this.satisfyInfo,
    this.satisfyStartTime,
    this.satisfyType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('satisfyDays', satisfyDays)
      ..put('satisfyEndTime', satisfyEndTime)
      ..put('satisfyInfo', satisfyInfo)
      ..put('satisfyStartTime', satisfyStartTime)
      ..put('satisfyType', satisfyType);
  }

  ExchangeModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    satisfyDays = json.asInt('satisfyDays');
    satisfyEndTime = json.asString('satisfyEndTime');
    satisfyInfo = json.asString('satisfyInfo');
    satisfyStartTime = json.asString('satisfyStartTime');
    satisfyType = json.asInt('satisfyType');
  }

  static ExchangeModel toBean(Map<String, dynamic> json) =>
      ExchangeModel.fromJson(json);
}
