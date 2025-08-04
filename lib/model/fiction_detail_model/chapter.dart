import 'package:json2dart_safe/json2dart.dart';

class Chapter {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  DateTime? createdAt;

  Chapter({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterId', chapterId)
      ..put('chapterNum', chapterNum)
      ..put('chapterTitle', chapterTitle)
      ..put('createdAt', createdAt?.toIso8601String());
  }

  Chapter.fromJson(Map<String, dynamic> json) {
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
  }

  static Chapter toBean(Map<String, dynamic> json) => Chapter.fromJson(json);
}
