/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-26 17:09:47
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-26 17:10:01
 * @FilePath: /tik_tok_app/lib/src/model/activity/activity_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ActivityModel {
  String? actEndAt;
  int? actId;
  String? actInitiator;
  String? actRemark;
  String? actReward;
  String? actRule;
  String? actScope;
  String? actStartAt;
  String? actSubTitle;
  String? actTitle;
  String? actUrl;
  String? altPicture;
  String? coverPicture;
  String? createdAt;
  String? id;
  int? jumpType;
  int? status;
  int? type;
  String? updatedAt;
  int? weight;

  ActivityModel({
    this.actEndAt,
    this.actId,
    this.actInitiator,
    this.actRemark,
    this.actReward,
    this.actRule,
    this.actScope,
    this.actStartAt,
    this.actSubTitle,
    this.actTitle,
    this.actUrl,
    this.altPicture,
    this.coverPicture,
    this.createdAt,
    this.id,
    this.jumpType,
    this.status,
    this.type,
    this.updatedAt,
    this.weight,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('actEndAt', actEndAt)
      ..put('actId', actId)
      ..put('actInitiator', actInitiator)
      ..put('actRemark', actRemark)
      ..put('actReward', actReward)
      ..put('actRule', actRule)
      ..put('actScope', actScope)
      ..put('actStartAt', actStartAt)
      ..put('actSubTitle', actSubTitle)
      ..put('actTitle', actTitle)
      ..put('actUrl', actUrl)
      ..put('altPicture', altPicture)
      ..put('coverPicture', coverPicture)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('jumpType', jumpType)
      ..put('status', status)
      ..put('type', type)
      ..put('updatedAt', updatedAt)
      ..put('weight', weight);
  }

  ActivityModel.fromJson(Map<String, dynamic> json) {
    actEndAt = json.asString('actEndAt');
    actId = json.asInt('actId');
    actInitiator = json.asString('actInitiator');
    actRemark = json.asString('actRemark');
    actReward = json.asString('actReward');
    actRule = json.asString('actRule');
    actScope = json.asString('actScope');
    actStartAt = json.asString('actStartAt');
    actSubTitle = json.asString('actSubTitle');
    actTitle = json.asString('actTitle');
    actUrl = json.asString('actUrl');
    altPicture = json.asString('altPicture');
    coverPicture = json.asString('coverPicture');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    jumpType = json.asInt('jumpType');
    status = json.asInt('status');
    type = json.asInt('type');
    updatedAt = json.asString('updatedAt');
    weight = json.asInt('weight');
  }

  static ActivityModel toBean(Map<String, dynamic> json) =>
      ActivityModel.fromJson(json);
}
