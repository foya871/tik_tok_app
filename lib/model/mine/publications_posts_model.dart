import 'package:json2dart_safe/json2dart.dart';

class PublicationsPostsModel {
  int? bu;
  String? checkAt;
  int? commentNum;
  String? contentText;
  int? dynamicId;
  int? dynamicMark;
  int? dynamicType;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? gender;
  List<String>? images;
  List<String>? coverImg; //图片
  int? interactive;
  bool? isAttention;
  bool? isFavorite;
  bool? isLike;
  bool? isRecommend;
  String? logo;
  String? nickName;
  String? notPass;
  int? price;
  int? realFavorites;
  int? realLikes;
  int? realWatchTimes;
  int? status;
  String? title;
  bool? topDynamic;
  String? topic;
  int? userId;
  Video? video;
  int? vipType;

  PublicationsPostsModel({
    this.bu,
    this.checkAt,
    this.commentNum,
    this.contentText,
    this.dynamicId,
    this.dynamicMark,
    this.dynamicType,
    this.fakeFavorites,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.gender,
    this.images,
    this.coverImg,
    this.interactive,
    this.isAttention,
    this.isFavorite,
    this.isLike,
    this.isRecommend,
    this.logo,
    this.nickName,
    this.notPass,
    this.price,
    this.realFavorites,
    this.realLikes,
    this.realWatchTimes,
    this.status,
    this.title,
    this.topDynamic,
    this.topic,
    this.userId,
    this.video,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('bu', bu)
      ..put('checkAt', checkAt)
      ..put('commentNum', commentNum)
      ..put('contentText', contentText)
      ..put('dynamicId', dynamicId)
      ..put('dynamicMark', dynamicMark)
      ..put('dynamicType', dynamicType)
      ..put('fakeFavorites', fakeFavorites)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('gender', gender)
      ..put('images', images)
      ..put('coverImg', coverImg)
      ..put('interactive', interactive)
      ..put('isAttention', isAttention)
      ..put('isFavorite', isFavorite)
      ..put('isLike', isLike)
      ..put('isRecommend', isRecommend)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('notPass', notPass)
      ..put('price', price)
      ..put('realFavorites', realFavorites)
      ..put('realLikes', realLikes)
      ..put('realWatchTimes', realWatchTimes)
      ..put('status', status)
      ..put('title', title)
      ..put('topDynamic', topDynamic)
      ..put('topic', topic)
      ..put('userId', userId)
      ..put('video', video?.toJson())
      ..put('vipType', vipType);
  }

  PublicationsPostsModel.fromJson(Map<String, dynamic> json) {
    bu = json.asInt('bu');
    checkAt = json.asString('checkAt');
    commentNum = json.asInt('commentNum');
    contentText = json.asString('contentText');
    dynamicId = json.asInt('dynamicId');
    dynamicMark = json.asInt('dynamicMark');
    dynamicType = json.asInt('dynamicType');
    fakeFavorites = json.asInt('fakeFavorites');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    gender = json.asInt('gender');
    images = json.asList<String>('images', null);
    coverImg = json.asList<String>('coverImg');
    interactive = json.asInt('interactive');
    isAttention = json.asBool('isAttention');
    isFavorite = json.asBool('isFavorite');
    isLike = json.asBool('isLike');
    isRecommend = json.asBool('isRecommend');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    notPass = json.asString('notPass');
    price = json.asInt('price');
    realFavorites = json.asInt('realFavorites');
    realLikes = json.asInt('realLikes');
    realWatchTimes = json.asInt('realWatchTimes');
    status = json.asInt('status');
    title = json.asString('title');
    topDynamic = json.asBool('topDynamic');
    topic = json.asString('topic');
    userId = json.asInt('userId');
    video = json.asBean(
        'video', (v) => Video.fromJson(Map<String, dynamic>.from(v)));
    vipType = json.asInt('vipType');
  }

  static PublicationsPostsModel toBean(Map<String, dynamic> json) =>
      PublicationsPostsModel.fromJson(json);
}

class CdnRes {
  String? id;
  String? line;
  int? mark;
  bool? vip;

  CdnRes({
    this.id,
    this.line,
    this.mark,
    this.vip,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark)
      ..put('vip', vip);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json.asInt('mark');
    vip = json.asBool('vip');
  }
}

class Video {
  String? authKey;
  CdnRes? cdnRes;
  String? coverImg;
  int? height;
  String? id;
  int? playTime;
  String? resourceTitle;
  String? title;
  String? videoUrl;
  int? width;

  Video({
    this.authKey,
    this.cdnRes,
    this.coverImg,
    this.height,
    this.id,
    this.playTime,
    this.resourceTitle,
    this.title,
    this.videoUrl,
    this.width,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', authKey)
      ..put('cdnRes', cdnRes?.toJson())
      ..put('coverImg', coverImg)
      ..put('height', height)
      ..put('id', id)
      ..put('playTime', playTime)
      ..put('resourceTitle', resourceTitle)
      ..put('title', title)
      ..put('videoUrl', videoUrl)
      ..put('width', width);
  }

  Video.fromJson(Map<String, dynamic> json) {
    authKey = json.asString('authKey');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRes.fromJson(Map<String, dynamic>.from(v)));
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    id = json.asString('id');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
  }
}
