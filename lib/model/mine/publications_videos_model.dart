import 'package:json2dart_safe/json2dart.dart';

class PublicationsVideosModel {
  List<String>? coverImg;
  int? coverImgMark;
  String? createdAt;
  int? fakeWatchNum;
  int? mark;
  int? playTime;
  int? price;
  String? reviewDate;
  String? notPass;
  String? title;
  List<String>? verticalImg;
  int? videoId;
  int? videoMark;
  int? videoType;

  PublicationsVideosModel({
    this.coverImg,
    this.coverImgMark,
    this.createdAt,
    this.fakeWatchNum,
    this.mark,
    this.playTime,
    this.price,
    this.reviewDate,
    this.title,
    this.verticalImg,
    this.videoId,
    this.videoMark,
    this.videoType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('coverImg', coverImg)
      ..put('coverImgMark', coverImgMark)
      ..put('createdAt', createdAt)
      ..put('fakeWatchNum', fakeWatchNum)
      ..put('mark', mark)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('reviewDate', reviewDate)
      ..put('title', title)
      ..put('notPass', notPass)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoMark', videoMark)
      ..put('videoType', videoType);
  }

  PublicationsVideosModel.fromJson(Map<String, dynamic> json) {
    coverImg = json.asList<String>('coverImg', null);
    coverImgMark = json.asInt('coverImgMark');
    createdAt = json.asString('createdAt');
    fakeWatchNum = json.asInt('fakeWatchNum');
    mark = json.asInt('mark');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    reviewDate = json.asString('reviewDate');
    title = json.asString('title');
    notPass = json.asString('notPass');
    verticalImg = json.asList<String>('verticalImg', null);
    videoId = json.asInt('videoId');
    videoMark = json.asInt('videoMark');
    videoType = json.asInt('videoType');
  }

  static PublicationsVideosModel toBean(Map<String, dynamic> json) =>
      PublicationsVideosModel.fromJson(json);
}
