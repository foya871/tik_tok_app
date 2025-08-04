import 'package:json2dart_safe/json2dart.dart';

class ComicsBaseModel {
  String? authorName;
  String? backImg;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? id;
  String? info;
  bool? isEnd;
  String? logo;
  String? nickName;
  int? realLikes;
  int? realWatchTimes;
  bool? recommend;
  List<StationList>? stationList;
  int? stationSort;
  int? status;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;

  ComicsBaseModel({
    this.authorName,
    this.backImg,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.id,
    this.info,
    this.isEnd,
    this.logo,
    this.nickName,
    this.realLikes,
    this.realWatchTimes,
    this.recommend,
    this.stationList,
    this.stationSort,
    this.status,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('chapterNewNum', chapterNewNum)
      ..put('classList', classList?.map((v) => v.toJson()).toList())
      ..put('comicsId', comicsId)
      ..put('comicsTitle', comicsTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('id', id)
      ..put('info', info)
      ..put('isEnd', isEnd)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('realLikes', realLikes)
      ..put('realWatchTimes', realWatchTimes)
      ..put('recommend', recommend)
      ..put('stationList', stationList?.map((v) => v.toJson()).toList())
      ..put('stationSort', stationSort)
      ..put('status', status)
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt)
      ..put('userId', userId);
  }

  ComicsBaseModel.fromJson(Map<String, dynamic> json) {
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    chapterNewNum = json.asInt('chapterNewNum');
    classList = json.asList<ClassList>(
        'classList', (v) => ClassList.fromJson(Map<String, dynamic>.from(v)));
    comicsId = json.asInt('comicsId');
    comicsTitle = json.asString('comicsTitle');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    id = json.asString('id');
    info = json.asString('info');
    isEnd = json.asBool('isEnd');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    realLikes = json.asInt('realLikes');
    realWatchTimes = json.asInt('realWatchTimes');
    recommend = json.asBool('recommend');
    stationList = json.asList<StationList>('stationList',
        (v) => StationList.fromJson(Map<String, dynamic>.from(v)));
    stationSort = json.asInt('stationSort');
    status = json.asInt('status');
    tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
  }

  static ComicsBaseModel toBean(Map<String, dynamic> json) =>
      ComicsBaseModel.fromJson(json);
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
