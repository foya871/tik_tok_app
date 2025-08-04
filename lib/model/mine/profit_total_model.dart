/*
 * @Author: wangdazhuang
 * @Date: 2024-10-17 21:40:55
 * @LastEditTime: 2024-10-17 21:42:49
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/src/model/mine/profit_total_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

class ProfitTotalModel {
  double? grade;
  double? promRatio;
  double? proxyRatio;
  double? todayIncome;
  double? totalIncome;

  ProfitTotalModel(
      {this.grade,
      this.promRatio,
      this.proxyRatio,
      this.todayIncome,
      this.totalIncome});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('grade', grade)
      ..put('promRatio', promRatio)
      ..put('proxyRatio', proxyRatio)
      ..put('todayIncome', todayIncome)
      ..put('totalIncome', totalIncome);
  }

  ProfitTotalModel.fromJson(Map<String, dynamic> json) {
    grade = json.asDouble('grade');
    promRatio = json.asDouble('promRatio');
    proxyRatio = json.asDouble('proxyRatio');
    todayIncome = json.asDouble('todayIncome');
    totalIncome = json.asDouble('totalIncome');
  }

  static ProfitTotalModel toBean(Map<String, dynamic> json) =>
      ProfitTotalModel.fromJson(json);
}
