import 'package:json2dart_safe/json2dart.dart';

import 'class_list.dart';
import 'tag_list.dart';

class FictionChapterDetailModel {
  String? backImg;
  bool? canWatch;
  int? chapterId;
  String? chapterTitle;
  List<ClassList>? classList;
  int? commentNum;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionSpace;
  int? fictionType;
  String? fictionUrl;
  int? income;
  String? info;
  String? playPath;
  int? playTime;
  int? price;
  int? reasonType;
  int? size;
  List<TagList>? tagList;
  DateTime? updatedAt;
  int? userId;

  FictionChapterDetailModel({
    this.backImg,
    this.canWatch,
    this.chapterId,
    this.chapterTitle,
    this.classList,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionSpace,
    this.fictionType,
    this.fictionUrl,
    this.income,
    this.info,
    this.playPath,
    this.playTime,
    this.price,
    this.reasonType,
    this.size,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('backImg', backImg)
      ..put('canWatch', canWatch)
      ..put('chapterId', chapterId)
      ..put('chapterTitle', chapterTitle)
      ..put('classList', classList?.map((e) => e.toJson()).toList())
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('fictionSpace', fictionSpace)
      ..put('fictionType', fictionType)
      ..put('fictionUrl', fictionUrl)
      ..put('income', income)
      ..put('info', info)
      ..put('playPath', playPath)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('size', size)
      ..put('tagList', tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId);
  }

  FictionChapterDetailModel.fromJson(Map<String, dynamic> json) {
    backImg = json.asString('backImg');
    canWatch = json.asBool('canWatch');
    chapterId = json.asInt('chapterId');
    chapterTitle = json.asString('chapterTitle');
    classList =
        json.asList('classList')?.map((e) => ClassList.fromJson(e)).toList();
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    fictionSpace = json.asInt('fictionSpace');
    fictionType = json.asInt('fictionType');
    fictionUrl = json.asString('fictionUrl');
    income = json.asInt('income');
    info = json.asString('info');
    playPath = json.asString('playPath');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    reasonType = json.asInt('reasonType');
    size = json.asInt('size');
    tagList = json.asList('tagList')?.map((e) => TagList.fromJson(e)).toList();
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
  }

  static FictionChapterDetailModel toBean(Map<String, dynamic> json) =>
      FictionChapterDetailModel.fromJson(json);
}
