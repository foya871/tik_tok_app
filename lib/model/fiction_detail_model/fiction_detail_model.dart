import 'package:json2dart_safe/json2dart.dart';

import 'anchor.dart';
import 'chapter.dart';
import 'class_list.dart';
import 'tag_list.dart';

class FictionDetailModel {
  Anchor? anchor;
  String? authorName;
  String? backImg;
  List<Chapter>? chapters;
  List<ClassList>? classList;
  int? commentNum;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? fictionType;
  int? income;
  String? info;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  int? price;
  List<TagList>? tagList;
  DateTime? updatedAt;
  int? userId;

  FictionDetailModel({
    this.anchor,
    this.authorName,
    this.backImg,
    this.chapters,
    this.classList,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.fictionType,
    this.income,
    this.info,
    this.isLike,
    this.lastReadChapterId,
    this.logo,
    this.nickName,
    this.price,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('anchor', anchor?.toJson())
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('chapters', chapters?.map((e) => e.toJson()).toList())
      ..put('classList', classList?.map((e) => e.toJson()).toList())
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('fictionId', fictionId)
      ..put('fictionSpace', fictionSpace)
      ..put('fictionTitle', fictionTitle)
      ..put('fictionType', fictionType)
      ..put('income', income)
      ..put('info', info)
      ..put('isLike', isLike)
      ..put('lastReadChapterId', lastReadChapterId)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('price', price)
      ..put('tagList', tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId);
  }

  FictionDetailModel.fromJson(Map<String, dynamic> json) {
    anchor = json['anchor'] != null ? Anchor.fromJson(json['anchor']) : null;
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    chapters =
        json.asList('chapters')?.map((e) => Chapter.fromJson(e)).toList();
    classList =
        json.asList('classList')?.map((e) => ClassList.fromJson(e)).toList();
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    fictionId = json.asInt('fictionId');
    fictionSpace = json.asInt('fictionSpace');
    fictionTitle = json.asString('fictionTitle');
    fictionType = json.asInt('fictionType');
    income = json.asInt('income');
    info = json.asString('info');
    isLike = json.asBool('isLike');
    lastReadChapterId = json.asInt('lastReadChapterId');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    price = json.asInt('price');
    tagList = json.asList('tagList')?.map((e) => TagList.fromJson(e)).toList();
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
  }

  static FictionDetailModel toBean(Map<String, dynamic> json) =>
      FictionDetailModel.fromJson(json);
}
