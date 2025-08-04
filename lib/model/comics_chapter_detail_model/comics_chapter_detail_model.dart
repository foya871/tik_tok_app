import 'package:json2dart_safe/json2dart.dart';

class ComicsChapterDetailModel {
  bool? canWatch;
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  List<String>? imgList;
  String? info;
  int? price;
  int? reasonType;
  DateTime? updatedAt;
  int? userId;
  int? watchCondition;

  ComicsChapterDetailModel({
    this.canWatch,
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.imgList,
    this.info,
    this.price,
    this.reasonType,
    this.updatedAt,
    this.userId,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('canWatch', canWatch)
      ..put('chapterId', chapterId)
      ..put('chapterNum', chapterNum)
      ..put('chapterTitle', chapterTitle)
      ..put('comicsId', comicsId)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('domain', domain)
      ..put('imgList', imgList)
      ..put('info', info)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId)
      ..put('watchCondition', watchCondition);
  }

  ComicsChapterDetailModel.fromJson(Map<String, dynamic> json) {
    canWatch = json.asBool('canWatch');
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    comicsId = json.asInt('comicsId');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    domain = json.asString('domain');
    imgList = json.asList('imgList')?.cast<String>();
    info = json.asString('info');
    price = json.asInt('price');
    reasonType = json.asInt('reasonType');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
    watchCondition = json.asInt('watchCondition');
  }

  static ComicsChapterDetailModel toBean(Map<String, dynamic> json) =>
      ComicsChapterDetailModel.fromJson(json);
}
