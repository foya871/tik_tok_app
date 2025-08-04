import 'package:json2dart_safe/json2dart.dart';

import 'tag_list.dart';

class FictionCellModel {
  int? chapterNewNum;
  String? coverImg;
  bool? end;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? fictionType;
  String? info;
  List<TagList>? tagList;
  DateTime? updatedAt;
  bool? watched;

  FictionCellModel({
    this.chapterNewNum,
    this.coverImg,
    this.end,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.fictionType,
    this.info,
    this.tagList,
    this.updatedAt,
    this.watched,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterNewNum', chapterNewNum)
      ..put('coverImg', coverImg)
      ..put('end', end)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('fictionId', fictionId)
      ..put('fictionSpace', fictionSpace)
      ..put('fictionTitle', fictionTitle)
      ..put('fictionType', fictionType)
      ..put('info', info)
      ..put('tagList', tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('watched', watched);
  }

  FictionCellModel.fromJson(Map<String, dynamic> json) {
    chapterNewNum = json.asInt('chapterNewNum');
    coverImg = json.asString('coverImg');
    end = json.asBool('end');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    fictionId = json.asInt('fictionId');
    fictionSpace = json.asInt('fictionSpace');
    fictionTitle = json.asString('fictionTitle');
    fictionType = json.asInt('fictionType');
    info = json.asString('info');
    tagList = json.asList('tagList')?.map((e) => TagList.fromJson(e)).toList();
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    watched = json.asBool('watched');
  }

  static FictionCellModel toBean(Map<String, dynamic> json) =>
      FictionCellModel.fromJson(json);
}
