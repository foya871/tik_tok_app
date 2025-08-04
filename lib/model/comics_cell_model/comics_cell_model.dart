import 'package:json2dart_safe/json2dart.dart';

class ComicsCellModel {
  int? chapterNewNum;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  DateTime? createdAt;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  bool? watched;

  ComicsCellModel({
    this.chapterNewNum,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.watched,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterNewNum', chapterNewNum)
      ..put('comicsId', comicsId)
      ..put('comicsTitle', comicsTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('info', info)
      ..put('isEnd', isEnd)
      ..put('watched', watched);
  }

  ComicsCellModel.fromJson(Map<String, dynamic> json) {
    chapterNewNum = json.asInt('chapterNewNum');
    comicsId = json.asInt('comicsId');
    comicsTitle = json.asString('comicsTitle');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    info = json.asString('info');
    isEnd = json.asBool('isEnd');
    watched = json.asBool('watched');
  }

  static ComicsCellModel toBean(Map<String, dynamic> json) =>
      ComicsCellModel.fromJson(json);
}
