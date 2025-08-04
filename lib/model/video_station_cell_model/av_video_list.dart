import 'package:json2dart_safe/json2dart.dart';

class AvVideoList {
  int? buyType;
  List<String>? classify;
  String? coverImg;
  DateTime? createdAt;
  int? disPrice;
  int? favorites;
  int? featuredOrFans;
  int? incomeCount;
  bool? isLike;
  String? playPath;
  int? playTime;
  String? previewUrl;
  int? price;
  int? size;
  String? subtitle;
  String? title;
  DateTime? updatedAt;
  int? userId;
  String? verticalImg;
  int? videoId;
  int? videoMark;
  int? videoType;
  String? videoUrl;
  int? watchNum;

  AvVideoList({
    this.buyType,
    this.classify,
    this.coverImg,
    this.createdAt,
    this.disPrice,
    this.favorites,
    this.featuredOrFans,
    this.incomeCount,
    this.isLike,
    this.playPath,
    this.playTime,
    this.previewUrl,
    this.price,
    this.size,
    this.subtitle,
    this.title,
    this.updatedAt,
    this.userId,
    this.verticalImg,
    this.videoId,
    this.videoMark,
    this.videoType,
    this.videoUrl,
    this.watchNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('buyType', buyType)
      ..put('classify', classify)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('disPrice', disPrice)
      ..put('favorites', favorites)
      ..put('featuredOrFans', featuredOrFans)
      ..put('incomeCount', incomeCount)
      ..put('isLike', isLike)
      ..put('playPath', playPath)
      ..put('playTime', playTime)
      ..put('previewUrl', previewUrl)
      ..put('price', price)
      ..put('size', size)
      ..put('subtitle', subtitle)
      ..put('title', title)
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('userId', userId)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoMark', videoMark)
      ..put('videoType', videoType)
      ..put('videoUrl', videoUrl)
      ..put('watchNum', watchNum);
  }

  AvVideoList.fromJson(Map<String, dynamic> json) {
    buyType = json.asInt('buyType');
    classify = json.asList('classify')?.cast<String>();
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    disPrice = json.asInt('disPrice');
    favorites = json.asInt('favorites');
    featuredOrFans = json.asInt('featuredOrFans');
    incomeCount = json.asInt('incomeCount');
    isLike = json.asBool('isLike');
    playPath = json.asString('playPath');
    playTime = json.asInt('playTime');
    previewUrl = json.asString('previewUrl');
    price = json.asInt('price');
    size = json.asInt('size');
    subtitle = json.asString('subtitle');
    title = json.asString('title');
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    userId = json.asInt('userId');
    verticalImg = json.asString('verticalImg');
    videoId = json.asInt('videoId');
    videoMark = json.asInt('videoMark');
    videoType = json.asInt('videoType');
    videoUrl = json.asString('videoUrl');
    watchNum = json.asInt('watchNum');
  }

  static AvVideoList toBean(Map<String, dynamic> json) =>
      AvVideoList.fromJson(json);
}
