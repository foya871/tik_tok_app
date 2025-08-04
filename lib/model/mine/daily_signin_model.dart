import 'package:json2dart_safe/json2dart.dart';

class DailySignInRespModel {
  int? dayNo;
  int? status;

  DailySignInRespModel({
    this.dayNo,
    this.status,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dayNo', dayNo)
      ..put('status', status);
  }

  DailySignInRespModel.fromJson(Map<String, dynamic> json) {
    dayNo = json.asInt('dayNo');
    status = json.asInt('status');
  }

  static DailySignInRespModel toBean(Map<String, dynamic> json) =>
      DailySignInRespModel.fromJson(json);
}
