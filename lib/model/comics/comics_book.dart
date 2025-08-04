import 'package:json2dart_safe/json2dart.dart';

class ComicsBookModel {
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isBooking;
  bool? isEnd;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  List<StationList>? stationList;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;
  int? firstChapterId;

  ComicsBookModel(
      {this.authorName,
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
      this.isBooking,
      this.isEnd,
      this.isLike,
      this.lastReadChapterId,
      this.logo,
      this.nickName,
      this.stationList,
      this.tagList,
      this.updatedAt,
      this.userId,
      this.firstChapterId});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('chapterList', chapterList?.map((v) => v.toJson()).toList())
      ..put('chapterNewNum', chapterNewNum)
      ..put('classList', classList?.map((v) => v.toJson()).toList())
      ..put('comicsId', comicsId)
      ..put('comicsTitle', comicsTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('info', info)
      ..put('isBooking', isBooking)
      ..put('isEnd', isEnd)
      ..put('isLike', isLike)
      ..put('lastReadChapterId', lastReadChapterId)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('stationList', stationList?.map((v) => v.toJson()).toList())
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt)
      ..put('userId', userId)
      ..put('firstChapterId', firstChapterId);
  }

  ComicsBookModel.fromJson(Map<String, dynamic> json) {
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    chapterList = json.asList<ChapterList>('chapterList',
        (v) => ChapterList.fromJson(Map<String, dynamic>.from(v)));
    chapterNewNum = json.asInt('chapterNewNum');
    classList = json.asList<ClassList>(
        'classList', (v) => ClassList.fromJson(Map<String, dynamic>.from(v)));
    comicsId = json.asInt('comicsId');
    comicsTitle = json.asString('comicsTitle');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    info = json.asString('info');
    isBooking = json.asBool('isBooking');
    isEnd = json.asBool('isEnd');
    isLike = json.asBool('isLike');
    lastReadChapterId = json.asInt('lastReadChapterId');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    stationList = json.asList<StationList>('stationList',
        (v) => StationList.fromJson(Map<String, dynamic>.from(v)));
    tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
    firstChapterId = json.asInt('firstChapterId');
  }

  static ComicsBookModel toBean(Map<String, dynamic> json) =>
      ComicsBookModel.fromJson(json);
}

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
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
      ..put('createdAt', createdAt)
      ..put('fakeWatchTimes', fakeWatchTimes);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    comicsId = json.asInt('comicsId');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
  }
}

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('title', title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    title = json.asString('title');
  }
}

class StationList {
  int? stationId;
  String? stationName;

  StationList({
    this.stationId,
    this.stationName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('stationId', stationId)
      ..put('stationName', stationName);
  }

  StationList.fromJson(Map<String, dynamic> json) {
    stationId = json.asInt('stationId');
    stationName = json.asString('stationName');
  }
}

class TagList {
  int? tagId;
  String? title;

  TagList({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagId', tagId)
      ..put('title', title);
  }

  TagList.fromJson(Map<String, dynamic> json) {
    tagId = json.asInt('tagId');
    title = json.asString('title');
  }
}
