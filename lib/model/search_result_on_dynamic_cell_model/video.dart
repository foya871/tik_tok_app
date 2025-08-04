import 'package:json2dart_safe/json2dart.dart';

class Video {
  String? authKey;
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
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    id = json.asString('id');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
  }

  static Video toBean(Map<String, dynamic> json) => Video.fromJson(json);
}
