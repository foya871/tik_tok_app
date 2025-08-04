import 'package:json2dart_safe/json2dart.dart';

class PostCommunityParams {
  String? contentText;
  int? dynamicType;
  List<String>? images;
  int? price;
  String? title;
  String? topic;
  Video? video;

  PostCommunityParams({
    this.contentText,
    this.dynamicType,
    this.images,
    this.price,
    this.title,
    this.topic,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('contentText', contentText)
      ..put('dynamicType', dynamicType)
      ..put('images', images)
      ..put('price', price)
      ..put('title', title)
      ..put('topic', topic)
      ..put('video', video?.toJson());
  }

  PostCommunityParams.fromJson(Map<String, dynamic> json) {
    contentText = json.asString('contentText');
    dynamicType = json.asInt('dynamicType');
    images = json.asList<String>('images', null);
    price = json.asInt('price');
    title = json.asString('title');
    topic = json.asString('topic');
    video = json.asBean(
        'video', (v) => Video.fromJson(Map<String, dynamic>.from(v)));
  }

  static PostCommunityParams toBean(Map<String, dynamic> json) =>
      PostCommunityParams.fromJson(json);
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
  String? id;
  int? playTime;
  String? title;
  String? videoUrl;

  Video({this.id, this.playTime, this.title, this.videoUrl});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('playTime', playTime)
      ..put('title', title)
      ..put('videoUrl', videoUrl);
  }

  Video.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    playTime = json.asInt('playTime');

    title = json.asString('title');
    videoUrl = json.asString('videoUrl');
  }
}
