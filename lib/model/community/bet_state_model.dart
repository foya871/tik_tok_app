import 'package:json2dart_safe/json2dart.dart';

class BetStateModel {
  int? betNum;
  int? winNum;

  BetStateModel({
    this.betNum,
    this.winNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('betNum', betNum)
      ..put('winNum', winNum);
  }

  BetStateModel.fromJson(Map<String, dynamic> json) {
    betNum = json.asInt('betNum');
    winNum = json.asInt('winNum');
  }

  static BetStateModel toBean(dynamic json) => BetStateModel.fromJson(json);
}
