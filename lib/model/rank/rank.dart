/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-29 11:37:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-10 19:44:28
 * @FilePath: /tik_tok_app/lib/src/model/rank/rank.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class RankModel {
  String? area;
  int? bu;
  String? bust;
  int? gender;
  bool? isAttention;
  String? logo;
  String? nickName;
  int? playNum;
  int? rechargeTotal;
  int? upType;
  int? userId;
  int? workNum;
  int? likeNum;

  RankModel(
      {this.area,
      this.bu,
      this.bust,
      this.gender,
      this.isAttention,
      this.logo,
      this.nickName,
      this.playNum,
      this.rechargeTotal,
      this.upType,
      this.userId,
      this.workNum,
      this.likeNum});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('area', area)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('gender', gender)
      ..put('isAttention', isAttention)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('playNum', playNum)
      ..put('rechargeTotal', rechargeTotal)
      ..put('upType', upType)
      ..put('userId', userId)
      ..put('workNum', workNum)
      ..put('likeNum', likeNum);
  }

  RankModel.fromJson(Map<String, dynamic> json) {
    area = json.asString('area');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    gender = json.asInt('gender');
    isAttention = json.asBool('isAttention');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    playNum = json.asInt('playNum');
    rechargeTotal = json.asInt('rechargeTotal');
    upType = json.asInt('upType');
    userId = json.asInt('userId');
    workNum = json.asInt('workNum');
    likeNum = json.asInt('likeNum');
  }

  static RankModel toBean(Map<String, dynamic> json) =>
      RankModel.fromJson(json);
}
