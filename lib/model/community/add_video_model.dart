import 'package:json2dart_safe/json2dart.dart';

class AddVideoModel {
  int? choiceId;
  String? city;
  String? coverImg;
  int? height;
  String? id;
  int? num;
  int? playTime;
  int? price;
  int? serialId;
  int? size;
  List<String>? tags;
  String? title;
  String? videoUrl;
  int? width;

  AddVideoModel({
    this.choiceId,
    this.city,
    this.coverImg,
    this.height,
    this.id,
    this.num,
    this.playTime,
    this.price,
    this.serialId,
    this.size,
    this.tags,
    this.title,
    this.videoUrl,
    this.width,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('choiceId', choiceId)
      ..put('city', city)
      ..put('coverImg', coverImg)
      ..put('height', height)
      ..put('id', id)
      ..put('num', num)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('serialId', serialId)
      ..put('size', size)
      ..put('tags', tags)
      ..put('title', title)
      ..put('videoUrl', videoUrl)
      ..put('width', width);
  }

  AddVideoModel.fromJson(Map<String, dynamic> json) {
    choiceId = json.asInt('choiceId');
    city = json.asString('city');
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    id = json.asString('id');
    num = json.asInt('num');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    serialId = json.asInt('serialId');
    size = json.asInt('size');
    tags = json.asList<String>('tags', null);
    title = json.asString('title');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
  }

  static AddVideoModel toBean(Map<String, dynamic> json) =>
      AddVideoModel.fromJson(json);
}
