import 'package:json2dart_safe/json2dart.dart';

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  DateTime? createdAt;
  int? fakeWatchTimes;

  ChapterList({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.fakeWatchTimes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterId', chapterId)
      ..put('chapterNum', chapterNum)
      ..put('chapterTitle', chapterTitle)
      ..put('comicsId', comicsId)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('fakeWatchTimes', fakeWatchTimes);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    comicsId = json.asInt('comicsId');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    fakeWatchTimes = json.asInt('fakeWatchTimes');
  }

  static ChapterList toBean(Map<String, dynamic> json) =>
      ChapterList.fromJson(json);
}
