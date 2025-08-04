import 'package:json2dart_safe/json2dart.dart';

import 'creator.dart';
import 'video.dart';

class SearchResultOnDynamicCellModel {
  DateTime? checkAt;
  int? commentNum;
  Creator? creator;
  int? dynamicId;
  int? dynamicType;
  List<String>? images;
  bool? isAttention;
  bool? isLike;
  int? likes;
  String? notPass;
  String? notes;
  bool? officialTopDynamic;
  int? status;
  String? title;
  bool? topDynamic;
  String? topic;
  Video? video;
  int? watchNum;

  SearchResultOnDynamicCellModel({
    this.checkAt,
    this.commentNum,
    this.creator,
    this.dynamicId,
    this.dynamicType,
    this.images,
    this.isAttention,
    this.isLike,
    this.likes,
    this.notPass,
    this.notes,
    this.officialTopDynamic,
    this.status,
    this.title,
    this.topDynamic,
    this.topic,
    this.video,
    this.watchNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('checkAt', checkAt?.toIso8601String())
      ..put('commentNum', commentNum)
      ..put('creator', creator?.toJson())
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('images', images)
      ..put('isAttention', isAttention)
      ..put('isLike', isLike)
      ..put('likes', likes)
      ..put('notPass', notPass)
      ..put('notes', notes)
      ..put('officialTopDynamic', officialTopDynamic)
      ..put('status', status)
      ..put('title', title)
      ..put('topDynamic', topDynamic)
      ..put('topic', topic)
      ..put('video', video?.toJson())
      ..put('watchNum', watchNum);
  }

  SearchResultOnDynamicCellModel.fromJson(Map<String, dynamic> json) {
    final checkAtStr = json.asString('checkAt');
    checkAt = checkAtStr != null ? DateTime.tryParse(checkAtStr) : null;
    commentNum = json.asInt('commentNum');
    creator =
        json['creator'] != null ? Creator.fromJson(json['creator']) : null;
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    images = json.asList('images')?.cast<String>();
    isAttention = json.asBool('isAttention');
    isLike = json.asBool('isLike');
    likes = json.asInt('likes');
    notPass = json.asString('notPass');
    notes = json.asString('notes');
    officialTopDynamic = json.asBool('officialTopDynamic');
    status = json.asInt('status');
    title = json.asString('title');
    topDynamic = json.asBool('topDynamic');
    topic = json.asString('topic');
    video = json['video'] != null ? Video.fromJson(json['video']) : null;
    watchNum = json.asInt('watchNum');
  }

  static SearchResultOnDynamicCellModel toBean(Map<String, dynamic> json) =>
      SearchResultOnDynamicCellModel.fromJson(json);
}
