/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 11:58:05
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 15:31:38
 * @FilePath: /tik_tok_app/lib/model/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class AnnouncementModel {
  int? annId;
  String? annJumpUrl;
  int? annPlatform;
  int? annType;
  String? appCenterUrl;
  String? buttonName;
  String? content;
  String? createdAt;
  String? creator;
  String? endTime;
  String? name;
  String? startTime;
  bool? status;
  String? updatedAt;

  AnnouncementModel.add(String this.content);

  AnnouncementModel({
    this.annId,
    this.annJumpUrl,
    this.annPlatform,
    this.annType,
    this.appCenterUrl,
    this.buttonName,
    this.content,
    this.createdAt,
    this.creator,
    this.endTime,
    this.name,
    this.startTime,
    this.status,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('annId', annId)
      ..put('annJumpUrl', annJumpUrl)
      ..put('annPlatform', annPlatform)
      ..put('annType', annType)
      ..put('appCenterUrl', appCenterUrl)
      ..put('buttonName', buttonName)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('creator', creator)
      ..put('endTime', endTime)
      ..put('name', name)
      ..put('startTime', startTime)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  AnnouncementModel.fromJson(Map<String, dynamic> json) {
    annId = json.asInt('annId');
    annJumpUrl = json.asString('annJumpUrl');
    annPlatform = json.asInt('annPlatform');
    annType = json.asInt('annType');
    appCenterUrl = json.asString('appCenterUrl');
    buttonName = json.asString('buttonName');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    creator = json.asString('creator');
    endTime = json.asString('endTime');
    name = json.asString('name');
    startTime = json.asString('startTime');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }
  AnnouncementModel.test() : this.content = "这是公告内容这是公告内容这是公告内容这是公告内容这是公告内容";

  static AnnouncementModel toBean(Map<String, dynamic> json) =>
      AnnouncementModel.fromJson(json);
}
