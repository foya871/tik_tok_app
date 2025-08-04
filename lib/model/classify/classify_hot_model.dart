import 'package:json2dart_safe/json2dart.dart';

class ClassifyHotModel {
  int? classifyId;
  String? coverImg;
  String? createdAt;
  String? hotTitle;
  String? id;
  int? mark;
  int? sortNum;
  String? updatedAt;
  int? videoMark;

  ClassifyHotModel({
    this.classifyId,
    this.coverImg,
    this.createdAt,
    this.hotTitle,
    this.id,
    this.mark,
    this.sortNum,
    this.updatedAt,
    this.videoMark,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId', classifyId)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('hotTitle', hotTitle)
      ..put('id', id)
      ..put('mark', mark)
      ..put('sortNum', sortNum)
      ..put('updatedAt', updatedAt)
      ..put('videoMark', videoMark);
  }

  ClassifyHotModel.fromJson(Map<String, dynamic> json) {
    classifyId = json.asInt('classifyId');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    hotTitle = json.asString('hotTitle');
    id = json.asString('id');
    mark = json.asInt('mark');
    sortNum = json.asInt('sortNum');
    updatedAt = json.asString('updatedAt');
    videoMark = json.asInt('videoMark');
  }

  static ClassifyHotModel toBean(Map<String, dynamic> json) =>
      ClassifyHotModel.fromJson(json);
}
