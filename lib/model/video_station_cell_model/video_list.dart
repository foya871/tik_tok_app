import 'package:json2dart_safe/json2dart.dart';

import 'creator.dart';

class VideoList {
  int? betId;
  String? city;
  int? commentNum;
  String? coverImg;
  DateTime? createdAt;
  Creator? creator;
  int? favorites;
  int? height;
  int? income;
  int? incomeCount;
  bool? like;
  int? likes;
  int? playTime;
  int? price;
  int? rankScore;
  DateTime? reviewDate;
  int? size;
  List<String>? tags;
  String? title;
  int? upTop;
  int? videoId;
  int? videoStatus;
  int? videoType;
  int? watchNum;
  int? width;

  VideoList({
    this.betId,
    this.city,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.creator,
    this.favorites,
    this.height,
    this.income,
    this.incomeCount,
    this.like,
    this.likes,
    this.playTime,
    this.price,
    this.rankScore,
    this.reviewDate,
    this.size,
    this.tags,
    this.title,
    this.upTop,
    this.videoId,
    this.videoStatus,
    this.videoType,
    this.watchNum,
    this.width,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('betId', betId)
      ..put('city', city)
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('creator', creator?.toJson())
      ..put('favorites', favorites)
      ..put('height', height)
      ..put('income', income)
      ..put('incomeCount', incomeCount)
      ..put('like', like)
      ..put('likes', likes)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('rankScore', rankScore)
      ..put('reviewDate', reviewDate?.toIso8601String())
      ..put('size', size)
      ..put('tags', tags)
      ..put('title', title)
      ..put('upTop', upTop)
      ..put('videoId', videoId)
      ..put('videoStatus', videoStatus)
      ..put('videoType', videoType)
      ..put('watchNum', watchNum)
      ..put('width', width);
  }

  VideoList.fromJson(Map<String, dynamic> json) {
    betId = json.asInt('betId');
    city = json.asString('city');
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    creator =
        json['creator'] != null ? Creator.fromJson(json['creator']) : null;
    favorites = json.asInt('favorites');
    height = json.asInt('height');
    income = json.asInt('income');
    incomeCount = json.asInt('incomeCount');
    like = json.asBool('like');
    likes = json.asInt('likes');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    rankScore = json.asInt('rankScore');
    final reviewDateStr = json.asString('reviewDate');
    reviewDate =
        reviewDateStr != null ? DateTime.tryParse(reviewDateStr) : null;
    size = json.asInt('size');
    tags = json.asList('tags')?.cast<String>();
    title = json.asString('title');
    upTop = json.asInt('upTop');
    videoId = json.asInt('videoId');
    videoStatus = json.asInt('videoStatus');
    videoType = json.asInt('videoType');
    watchNum = json.asInt('watchNum');
    width = json.asInt('width');
  }

  static VideoList toBean(Map<String, dynamic> json) =>
      VideoList.fromJson(json);
}
