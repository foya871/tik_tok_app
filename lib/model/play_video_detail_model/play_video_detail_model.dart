import 'package:json2dart_safe/json2dart.dart';

import 'cdn_res.dart';

class PlayVideoDetailModel {
  int? videoId;
  String? title;
  dynamic subtitle;
  String? videoUrl;
  String? checkSum;
  List<String>? coverImg;
  List<dynamic>? verticalImg;
  List<String>? tagTitles;
  int? playTime;
  int? size;
  int? fakeLikes;
  int? fakeWatchNum;
  int? commentNum;
  int? price;
  int? height;
  int? width;
  bool? like;
  bool? canWatch;
  int? reasonType;
  int? videoType;
  dynamic playPath;
  int? videoMark;
  int? userId;
  String? nickName;
  dynamic logo;
  CdnRes? cdnRes;
  String? authKey;
  DateTime? createdAt;

  PlayVideoDetailModel({
    this.videoId,
    this.title,
    this.subtitle,
    this.videoUrl,
    this.checkSum,
    this.coverImg,
    this.verticalImg,
    this.tagTitles,
    this.playTime,
    this.size,
    this.fakeLikes,
    this.fakeWatchNum,
    this.commentNum,
    this.price,
    this.height,
    this.width,
    this.like,
    this.canWatch,
    this.reasonType,
    this.videoType,
    this.playPath,
    this.videoMark,
    this.userId,
    this.nickName,
    this.logo,
    this.cdnRes,
    this.authKey,
    this.createdAt,
  });

  PlayVideoDetailModel copyWith({
    int? videoId,
    String? title,
    dynamic subtitle,
    String? videoUrl,
    String? checkSum,
    List<String>? coverImg,
    List<dynamic>? verticalImg,
    List<String>? tagTitles,
    int? playTime,
    int? size,
    int? fakeLikes,
    int? fakeWatchNum,
    int? commentNum,
    int? price,
    int? height,
    int? width,
    bool? like,
    bool? canWatch,
    int? reasonType,
    int? videoType,
    dynamic playPath,
    int? videoMark,
    int? userId,
    String? nickName,
    dynamic logo,
    CdnRes? cdnRes,
    String? authKey,
    DateTime? createdAt,
  }) {
    return PlayVideoDetailModel(
      videoId: videoId ?? this.videoId,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      videoUrl: videoUrl ?? this.videoUrl,
      checkSum: checkSum ?? this.checkSum,
      coverImg: coverImg ?? this.coverImg,
      verticalImg: verticalImg ?? this.verticalImg,
      tagTitles: tagTitles ?? this.tagTitles,
      playTime: playTime ?? this.playTime,
      size: size ?? this.size,
      fakeLikes: fakeLikes ?? this.fakeLikes,
      fakeWatchNum: fakeWatchNum ?? this.fakeWatchNum,
      commentNum: commentNum ?? this.commentNum,
      price: price ?? this.price,
      height: height ?? this.height,
      width: width ?? this.width,
      like: like ?? this.like,
      canWatch: canWatch ?? this.canWatch,
      reasonType: reasonType ?? this.reasonType,
      videoType: videoType ?? this.videoType,
      playPath: playPath ?? this.playPath,
      videoMark: videoMark ?? this.videoMark,
      userId: userId ?? this.userId,
      nickName: nickName ?? this.nickName,
      logo: logo ?? this.logo,
      cdnRes: cdnRes ?? this.cdnRes,
      authKey: authKey ?? this.authKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoId', videoId)
      ..put('title', title)
      ..put('subtitle', subtitle)
      ..put('videoUrl', videoUrl)
      ..put('checkSum', checkSum)
      ..put('coverImg', coverImg)
      ..put('verticalImg', verticalImg)
      ..put('tagTitles', tagTitles)
      ..put('playTime', playTime)
      ..put('size', size)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchNum', fakeWatchNum)
      ..put('commentNum', commentNum)
      ..put('price', price)
      ..put('height', height)
      ..put('width', width)
      ..put('like', like)
      ..put('canWatch', canWatch)
      ..put('reasonType', reasonType)
      ..put('videoType', videoType)
      ..put('playPath', playPath)
      ..put('videoMark', videoMark)
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('cdnRes', cdnRes?.toJson())
      ..put('authKey', authKey)
      ..put('createdAt', createdAt?.toIso8601String());
  }

  PlayVideoDetailModel.fromJson(Map<String, dynamic> json) {
    videoId = json.asInt('videoId');
    title = json.asString('title');
    subtitle = json['subtitle'];
    videoUrl = json.asString('videoUrl');
    checkSum = json.asString('checkSum');
    coverImg = json.asList('coverImg')?.cast<String>();
    verticalImg = json.asList('verticalImg');
    tagTitles = json.asList('tagTitles')?.cast<String>();
    playTime = json.asInt('playTime');
    size = json.asInt('size');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchNum = json.asInt('fakeWatchNum');
    commentNum = json.asInt('commentNum');
    price = json.asInt('price');
    height = json.asInt('height');
    width = json.asInt('width');
    like = json.asBool('like');
    canWatch = json.asBool('canWatch');
    reasonType = json.asInt('reasonType');
    videoType = json.asInt('videoType');
    playPath = json['playPath'];
    videoMark = json.asInt('videoMark');
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json['logo'];
    cdnRes = json['cdnRes'] != null ? CdnRes.fromJson(json['cdnRes']) : null;
    authKey = json.asString('authKey');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
  }

  static PlayVideoDetailModel toBean(Map<String, dynamic> json) =>
      PlayVideoDetailModel.fromJson(json);
}
