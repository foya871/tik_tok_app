import 'package:json2dart_safe/json2dart.dart';

import 'chapter_list.dart';
import 'class_list.dart';
import 'station_list.dart';
import 'tag_list.dart';

class ComicsDetailModel {
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  int? payType;
  bool? purRecord;
  List<StationList>? stationList;
  List<TagList>? tagList;
  DateTime? updatedAt;
  int? userId;

  ComicsDetailModel({
    this.authorName,
    this.backImg,
    this.chapterList,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.isLike,
    this.lastReadChapterId,
    this.logo,
    this.nickName,
    this.payType,
    this.purRecord,
    this.stationList,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  ComicsDetailModel copyWith({
    String? authorName,
    String? backImg,
    List<ChapterList>? chapterList,
    int? chapterNewNum,
    List<ClassList>? classList,
    int? comicsId,
    String? comicsTitle,
    String? coverImg,
    DateTime? createdAt,
    String? domain,
    int? fakeLikes,
    int? fakeWatchTimes,
    String? info,
    bool? isEnd,
    bool? isLike,
    int? lastReadChapterId,
    String? logo,
    String? nickName,
    int? payType,
    bool? purRecord,
    List<StationList>? stationList,
    List<TagList>? tagList,
    DateTime? updatedAt,
    int? userId,
  }) {
    return ComicsDetailModel(
      authorName: authorName ?? this.authorName,
      backImg: backImg ?? this.backImg,
      chapterList: chapterList ?? this.chapterList,
      chapterNewNum: chapterNewNum ?? this.chapterNewNum,
      classList: classList ?? this.classList,
      comicsId: comicsId ?? this.comicsId,
      comicsTitle: comicsTitle ?? this.comicsTitle,
      coverImg: coverImg ?? this.coverImg,
      createdAt: createdAt ?? this.createdAt,
      domain: domain ?? this.domain,
      fakeLikes: fakeLikes ?? this.fakeLikes,
      fakeWatchTimes: fakeWatchTimes ?? this.fakeWatchTimes,
      info: info ?? this.info,
      isEnd: isEnd ?? this.isEnd,
      isLike: isLike ?? this.isLike,
      lastReadChapterId: lastReadChapterId ?? this.lastReadChapterId,
      logo: logo ?? this.logo,
      nickName: nickName ?? this.nickName,
      payType: payType ?? this.payType,
      purRecord: purRecord ?? this.purRecord,
      stationList: stationList ?? this.stationList,
      tagList: tagList ?? this.tagList,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('chapterList', chapterList?.map((e) => e.toJson()).toList())
      ..put('chapterNewNum', chapterNewNum)
      ..put('classList', classList?.map((e) => e.toJson()).toList())
      ..put('comicsId', comicsId)
      ..put('comicsTitle', comicsTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('info', info)
      ..put('isEnd', isEnd)
      ..put('isLike', isLike)
      ..put('lastReadChapterId', lastReadChapterId)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('payType', payType)
      ..put('purRecord', purRecord)
      ..put('stationList', stationList?.map((e) => e.toJson()).toList())
      ..put('tagList', tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId);
  }

  ComicsDetailModel.fromJson(Map<String, dynamic> json) {
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    chapterList = json
        .asList('chapterList')
        ?.map((e) => ChapterList.fromJson(e))
        .toList();
    chapterNewNum = json.asInt('chapterNewNum');
    classList =
        json.asList('classList')?.map((e) => ClassList.fromJson(e)).toList();
    comicsId = json.asInt('comicsId');
    comicsTitle = json.asString('comicsTitle');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    info = json.asString('info');
    isEnd = json.asBool('isEnd');
    isLike = json.asBool('isLike');
    lastReadChapterId = json.asInt('lastReadChapterId');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    payType = json.asInt('payType');
    purRecord = json.asBool('purRecord');
    stationList = json
        .asList('stationList')
        ?.map((e) => StationList.fromJson(e))
        .toList();
    tagList = json.asList('tagList')?.map((e) => TagList.fromJson(e)).toList();
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
  }

  static ComicsDetailModel toBean(Map<String, dynamic> json) =>
      ComicsDetailModel.fromJson(json);
}
