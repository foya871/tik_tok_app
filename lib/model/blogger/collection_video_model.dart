import 'package:json2dart_safe/json2dart.dart';

class CollectionVideoModel {
  int? videoId;
  String? title;
  String? coverImg;
  int? playTime;
  int? size;
  int? height;
  int? width;
  List<String>? tags;
  Creator? creator;
  String? city;
  int? likes;
  int? favorites;
  int? watchNum;
  int? commentNum;
  int? price;
  int? videoType;
  bool? like;
  int? upTop;
  int? videoStatus;
  int? incomeCount;
  int? income;
  String? reviewDate;
  String? betId;
  String? createdAt;
  double? rankScore;

  CollectionVideoModel({
    this.videoId,
    this.title,
    this.coverImg,
    this.playTime,
    this.size,
    this.height,
    this.width,
    this.tags,
    this.creator,
    this.city,
    this.likes,
    this.favorites,
    this.watchNum,
    this.commentNum,
    this.price,
    this.videoType,
    this.like,
    this.upTop,
    this.videoStatus,
    this.incomeCount,
    this.income,
    this.reviewDate,
    this.betId,
    this.createdAt,
    this.rankScore,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoId', videoId)
      ..put('title', title)
      ..put('coverImg', coverImg)
      ..put('playTime', playTime)
      ..put('size', size)
      ..put('height', height)
      ..put('width', width)
      ..put('tags', tags)
      ..put('creator', creator?.toJson())
      ..put('city', city)
      ..put('likes', likes)
      ..put('favorites', favorites)
      ..put('watchNum', watchNum)
      ..put('commentNum', commentNum)
      ..put('price', price)
      ..put('videoType', videoType)
      ..put('like', like)
      ..put('upTop', upTop)
      ..put('videoStatus', videoStatus)
      ..put('incomeCount', incomeCount)
      ..put('income', income)
      ..put('reviewDate', reviewDate)
      ..put('betId', betId)
      ..put('createdAt', createdAt)
      ..put('rankScore', rankScore);
  }

  CollectionVideoModel.fromJson(Map<String, dynamic> json) {
    videoId = json.asInt('videoId');
    title = json.asString('title');
    coverImg = json.asString('coverImg');
    playTime = json.asInt('playTime');
    size = json.asInt('size');
    height = json.asInt('height');
    width = json.asInt('width');
    tags = json.asList<String>('tags', null);
    creator = json.asBean(
        'creator', (v) => Creator.fromJson(v as Map<String, dynamic>));
    city = json.asString('city');
    likes = json.asInt('likes');
    favorites = json.asInt('favorites');
    watchNum = json.asInt('watchNum');
    commentNum = json.asInt('commentNum');
    price = json.asInt('price');
    videoType = json.asInt('videoType');
    like = json.asBool('like');
    upTop = json.asInt('upTop');
    videoStatus = json.asInt('videoStatus');
    incomeCount = json.asInt('incomeCount');
    income = json.asInt('income');
    reviewDate = json.asString('reviewDate');
    betId = json.asString('betId');
    createdAt = json.asString('createdAt');
    rankScore = json.asDouble('rankScore');
  }

  static CollectionVideoModel toBean(Map<String, dynamic> json) =>
      CollectionVideoModel.fromJson(json);
}

class Creator {
  int? userId;
  String? nickName;
  String? logo;
  String? vipType;

  Creator({
    this.userId,
    this.nickName,
    this.logo,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('vipType', vipType);
  }

  Creator.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    vipType = json.asString('vipType');
  }
}
