import 'package:json2dart_safe/json2dart.dart';

class AgentDataModel {
  int? bala;
  int? fourInviteUserTotal;
  int? monthPromoteBalanceTotal;
  int? monthPromotePerformanceTotal;
  int? monthPromotePersonNum;
  int? oneInviteUserTotal;
  int? promoteBalanceTotal;
  int? promotePerformanceTotal;
  int? promoteTotalPersonNum;
  int? threeInviteUserTotal;
  int? todayPromoteBalanceTotal;
  int? todayPromotePerformanceTotal;
  int? todayPromotePersonNum;
  int? twoInviteUserTotal;

  AgentDataModel({
    this.bala,
    this.fourInviteUserTotal,
    this.monthPromoteBalanceTotal,
    this.monthPromotePerformanceTotal,
    this.monthPromotePersonNum,
    this.oneInviteUserTotal,
    this.promoteBalanceTotal,
    this.promotePerformanceTotal,
    this.promoteTotalPersonNum,
    this.threeInviteUserTotal,
    this.todayPromoteBalanceTotal,
    this.todayPromotePerformanceTotal,
    this.todayPromotePersonNum,
    this.twoInviteUserTotal,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('bala', bala)
      ..put('fourInviteUserTotal', fourInviteUserTotal)
      ..put('monthPromoteBalanceTotal', monthPromoteBalanceTotal)
      ..put('monthPromotePerformanceTotal', monthPromotePerformanceTotal)
      ..put('monthPromotePersonNum', monthPromotePersonNum)
      ..put('oneInviteUserTotal', oneInviteUserTotal)
      ..put('promoteBalanceTotal', promoteBalanceTotal)
      ..put('promotePerformanceTotal', promotePerformanceTotal)
      ..put('promoteTotalPersonNum', promoteTotalPersonNum)
      ..put('threeInviteUserTotal', threeInviteUserTotal)
      ..put('todayPromoteBalanceTotal', todayPromoteBalanceTotal)
      ..put('todayPromotePerformanceTotal', todayPromotePerformanceTotal)
      ..put('todayPromotePersonNum', todayPromotePersonNum)
      ..put('twoInviteUserTotal', twoInviteUserTotal);
  }

  AgentDataModel.fromJson(Map<String, dynamic> json) {
    bala = json.asInt('bala');
    fourInviteUserTotal = json.asInt('fourInviteUserTotal');
    monthPromoteBalanceTotal = json.asInt('monthPromoteBalanceTotal');
    monthPromotePerformanceTotal = json.asInt('monthPromotePerformanceTotal');
    monthPromotePersonNum = json.asInt('monthPromotePersonNum');
    oneInviteUserTotal = json.asInt('oneInviteUserTotal');
    promoteBalanceTotal = json.asInt('promoteBalanceTotal');
    promotePerformanceTotal = json.asInt('promotePerformanceTotal');
    promoteTotalPersonNum = json.asInt('promoteTotalPersonNum');
    threeInviteUserTotal = json.asInt('threeInviteUserTotal');
    todayPromoteBalanceTotal = json.asInt('todayPromoteBalanceTotal');
    todayPromotePerformanceTotal = json.asInt('todayPromotePerformanceTotal');
    todayPromotePersonNum = json.asInt('todayPromotePersonNum');
    twoInviteUserTotal = json.asInt('twoInviteUserTotal');
  }

  static AgentDataModel toBean(Map<String, dynamic> json) =>
      AgentDataModel.fromJson(json);
}
