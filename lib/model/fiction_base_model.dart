/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-02-25 13:08:27
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-03-01 17:41:44
 * @FilePath: /xhs_app/lib/model/fiction/FictionBaseModel.dart
 * @Description: 
 * Copyright (c) 2025 by ${git_name} email: ${git_email}, All Rights Reserved.
 */
import 'package:json2dart_safe/json2dart.dart';

///小说实体类

class FictionBaseModel {
  List<FictionBase>? data;
  String? domain;

  FictionBaseModel({
    this.data,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('data', data?.map((v) => v.toJson()).toList())
      ..put('domain', domain);
  }

  FictionBaseModel.fromJson(Map<String, dynamic> json) {
    data = json.asList<FictionBase>(
        'data', (v) => FictionBase.fromJson(v as Map<String, dynamic>));
    domain = json.asString('domain');
  }

  static FictionBaseModel toBean(Map<String, dynamic> json) =>
      FictionBaseModel.fromJson(json);
}

class FictionBase {
  int? fictionId;
  String? fictionTitle;
  String? coverImg;
  int? fictionType;
  String? fictionSpace;
  List<TagList>? tagList;
  String? info;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? chapterNewNum;
  bool? end;
  bool? watched;
  String? updatedAt;

  FictionBase({
    this.fictionId,
    this.fictionTitle,
    this.coverImg,
    this.fictionType,
    this.fictionSpace,
    this.tagList,
    this.info,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.chapterNewNum,
    this.end,
    this.watched,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('fictionId', fictionId)
      ..put('fictionTitle', fictionTitle)
      ..put('coverImg', coverImg)
      ..put('fictionType', fictionType)
      ..put('fictionSpace', fictionSpace)
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('info', info)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('chapterNewNum', chapterNewNum)
      ..put('end', end)
      ..put('watched', watched)
      ..put('updatedAt', updatedAt);
  }

  FictionBase.fromJson(Map<String, dynamic> json) {
    fictionId = json.asInt('fictionId');
    fictionTitle = json.asString('fictionTitle');
    coverImg = json.asString('coverImg');
    fictionType = json.asInt('fictionType');
    fictionSpace = json.asString('fictionSpace');
    tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(v as Map<String, dynamic>));
    info = json.asString('info');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    chapterNewNum = json.asInt('chapterNewNum');
    end = json.asBool('end');
    watched = json.asBool('watched');
    updatedAt = json.asString('updatedAt');
  }

  static FictionBase toBean(Map<String, dynamic> json) =>
      FictionBase.fromJson(json);
}

class TagList {
  int? tagId;
  String? title;

  TagList({
    this.tagId,
    this.title,
  });

  Map<dynamic, dynamic> toJson() {
    return <dynamic, dynamic>{}
      ..put('tagId', tagId)
      ..put('title', title);
  }

  TagList.fromJson(Map<dynamic, dynamic> json) {
    tagId = json.asInt('tagId');
    title = json.asString('title');
  }
}
