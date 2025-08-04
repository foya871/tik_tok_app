import 'package:json2dart_safe/json2dart.dart';

class SearchResultOnVideoCellModel {
  int? clickNum;
  int? commentNum;
  String? coverImg;
  DateTime? createdAt;
  int? favorites;
  int? height;
  int? likes;
  int? playTime;
  int? price;
  int? realShareNum;
  DateTime? reviewDate;
  int? size;
  List<String>? tags;
  String? title;
  String? verticalImg;
  int? videoId;
  int? videoMark;
  int? videoType;
  int? watchNum;
  int? width;

  SearchResultOnVideoCellModel({
    this.clickNum,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.favorites,
    this.height,
    this.likes,
    this.playTime,
    this.price,
    this.realShareNum,
    this.reviewDate,
    this.size,
    this.tags,
    this.title,
    this.verticalImg,
    this.videoId,
    this.videoMark,
    this.videoType,
    this.watchNum,
    this.width,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('clickNum', clickNum)
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('favorites', favorites)
      ..put('height', height)
      ..put('likes', likes)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('realShareNum', realShareNum)
      ..put('reviewDate', reviewDate?.toIso8601String())
      ..put('size', size)
      ..put('tags', tags)
      ..put('title', title)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoMark', videoMark)
      ..put('videoType', videoType)
      ..put('watchNum', watchNum)
      ..put('width', width);
  }

  SearchResultOnVideoCellModel.fromJson(Map<String, dynamic> json) {
    clickNum = json.asInt('clickNum');
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    favorites = json.asInt('favorites');
    height = json.asInt('height');
    likes = json.asInt('likes');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    realShareNum = json.asInt('realShareNum');
    final reviewDateStr = json.asString('reviewDate');
    reviewDate =
        reviewDateStr != null ? DateTime.tryParse(reviewDateStr) : null;
    size = json.asInt('size');
    tags = json.asList('tags')?.cast<String>();
    title = json.asString('title');
    verticalImg = json.asString('verticalImg');
    videoId = json.asInt('videoId');
    videoMark = json.asInt('videoMark');
    videoType = json.asInt('videoType');
    watchNum = json.asInt('watchNum');
    width = json.asInt('width');
  }

  static SearchResultOnVideoCellModel toBean(Map<String, dynamic> json) =>
      SearchResultOnVideoCellModel.fromJson(json);
}
