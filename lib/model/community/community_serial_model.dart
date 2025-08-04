import 'package:json2dart_safe/json2dart.dart';

class CommunitySerialModel {
  String? coverImg;
  String? createdAt;
  String? id;
  String? name;
  int? serialId;
  String? updatedAt;
  int? userId;
  int? videoNum;

  CommunitySerialModel({
    this.coverImg,
    this.createdAt,
    this.id,
    this.name,
    this.serialId,
    this.updatedAt,
    this.userId,
    this.videoNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('name', name)
      ..put('serialId', serialId)
      ..put('updatedAt', updatedAt)
      ..put('userId', userId)
      ..put('videoNum', videoNum);
  }

  CommunitySerialModel.fromJson(Map<String, dynamic> json) {
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    name = json.asString('name');
    serialId = json.asInt('serialId');
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
    videoNum = json.asInt('videoNum');
  }

  static CommunitySerialModel toBean(Map<String, dynamic> json) =>
      CommunitySerialModel.fromJson(json);
}
