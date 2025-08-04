import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';

class GroupMembersModel {
  String? coverImg;
  String? createdAt;
  int? groupId;
  int? groupPrice;
  String? id;
  String? info;
  int? limitGroup;
  int? nowJoin;
  List<Participants>? participants;
  int? price;
  String? remarks;
  String? startTime;
  int? status;
  String? stopTime;
  List<RechargeTypeModel>? types;
  String? updatedAt;
  int? vipCardId;
  bool? buyGroupNot;

  GroupMembersModel({
    this.coverImg,
    this.createdAt,
    this.groupId,
    this.groupPrice,
    this.id,
    this.info,
    this.limitGroup,
    this.nowJoin,
    this.participants,
    this.price,
    this.remarks,
    this.startTime,
    this.status,
    this.stopTime,
    this.types,
    this.updatedAt,
    this.vipCardId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('groupId', groupId)
      ..put('groupPrice', groupPrice)
      ..put('id', id)
      ..put('info', info)
      ..put('limitGroup', limitGroup)
      ..put('nowJoin', nowJoin)
      ..put('participants', participants?.map((v) => v.toJson()).toList())
      ..put('price', price)
      ..put('remarks', remarks)
      ..put('startTime', startTime)
      ..put('status', status)
      ..put('stopTime', stopTime)
      ..put('types', types?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt)
      ..put('buyGroupNot', buyGroupNot)
      ..put('vipCardId', vipCardId);
  }

  GroupMembersModel.fromJson(Map<String, dynamic> json) {
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    groupId = json.asInt('groupId');
    groupPrice = json.asInt('groupPrice');
    id = json.asString('id');
    info = json.asString('info');
    limitGroup = json.asInt('limitGroup');
    nowJoin = json.asInt('nowJoin');
    participants = json.asList<Participants>('participants',
        (v) => Participants.fromJson(Map<String, dynamic>.from(v)));
    price = json.asInt('price');
    remarks = json.asString('remarks');
    startTime = json.asString('startTime');
    status = json.asInt('status');
    stopTime = json.asString('stopTime');
    types = json.asList<RechargeTypeModel>('types', RechargeTypeModel.toBean);
    updatedAt = json.asString('updatedAt');
    vipCardId = json.asInt('vipCardId');
    buyGroupNot = json.asBool('buyGroupNot');
  }

  static GroupMembersModel toBean(Map<String, dynamic> json) =>
      GroupMembersModel.fromJson(json);
}

class Participants {
  String? logo;
  String? nickName;
  int? userId;

  Participants({
    this.logo,
    this.nickName,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId);
  }

  Participants.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
  }
}
