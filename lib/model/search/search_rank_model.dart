import 'package:json2dart_safe/json2dart.dart';

class SearchRankModel {
  List<HotRank>? hotRank;
  List<BloggerRank>? bloggerRank;
  String? consumptionRank;
  String? rewardRank;
  List<VideoRank>? videoRank;

  SearchRankModel({
    this.hotRank,
    this.bloggerRank,
    this.consumptionRank,
    this.rewardRank,
    this.videoRank,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('hotRank', hotRank?.map((v) => v.toJson()).toList())
      ..put('bloggerRank', bloggerRank?.map((v) => v.toJson()).toList())
      ..put('consumptionRank', consumptionRank)
      ..put('rewardRank', rewardRank)
      ..put('videoRank', videoRank?.map((v) => v.toJson()).toList());
  }

  SearchRankModel.fromJson(Map<String, dynamic> json) {
    hotRank = json.asList<HotRank>(
        'hotRank', (v) => HotRank.fromJson(v as Map<String, dynamic>));
    bloggerRank = json.asList<BloggerRank>(
        'bloggerRank', (v) => BloggerRank.fromJson(v as Map<String, dynamic>));
    consumptionRank = json.asString('consumptionRank');
    rewardRank = json.asString('rewardRank');
    videoRank = json.asList<VideoRank>(
        'videoRank', (v) => VideoRank.fromJson(v as Map<String, dynamic>));
  }

  static SearchRankModel toBean(Map<String, dynamic> json) =>
      SearchRankModel.fromJson(json);
}

class HotRank {
  int? videoId;
  String? title;
  String? type;
  int? watchNum;

  HotRank({
    this.videoId,
    this.title,
    this.type,
    this.watchNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoId', videoId)
      ..put('title', title)
      ..put('type', type)
      ..put('watchNum', watchNum);
  }

  HotRank.fromJson(Map<String, dynamic> json) {
    videoId = json.asInt('videoId');
    title = json.asString('title');
    type = json.asString('type');
    watchNum = json.asInt('watchNum');
  }
}

class BloggerRank {
  int? userId;
  String? nickName;
  String? logo;
  int? bu;

  BloggerRank({
    this.userId,
    this.nickName,
    this.logo,
    this.bu,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('bu', bu);
  }

  BloggerRank.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    bu = json.asInt('bu');
  }

  static BloggerRank toBean(Map<String, dynamic> json) =>
      BloggerRank.fromJson(json);
}

class VideoRank {
  int? videoId;
  String? title;
  String? coverImg;
  String? playTime;
  List<String>? tags;
  String? likes;
  int? watchNum;

  VideoRank({
    this.videoId,
    this.title,
    this.coverImg,
    this.playTime,
    this.tags,
    this.likes,
    this.watchNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoId', videoId)
      ..put('title', title)
      ..put('coverImg', coverImg)
      ..put('playTime', playTime)
      ..put('tags', tags)
      ..put('likes', likes)
      ..put('watchNum', watchNum);
  }

  VideoRank.fromJson(Map<String, dynamic> json) {
    videoId = json.asInt('videoId');
    title = json.asString('title');
    coverImg = json.asString('coverImg');
    playTime = json.asString('playTime');
    tags = json.asList<String>('tags', null);
    likes = json.asString('likes');
    watchNum = json.asInt('watchNum');
  }

  static VideoRank toBean(Map<String, dynamic> json) =>
      VideoRank.fromJson(json);

  String getTags() => "#${tags?.join(' #') ?? ''}";
}
