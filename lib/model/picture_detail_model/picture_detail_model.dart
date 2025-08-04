import 'package:json2dart_safe/json2dart.dart';

class PictureDetailModel {
  String? coverImg;
  int? fakeFavoritesNum;
  bool? favorite;
  int? favoritesNum;
  List<String>? imgList;
  int? imgNum;
  int? portrayPicId;
  int? picType;
  String? title;

  PictureDetailModel({
    this.coverImg,
    this.fakeFavoritesNum,
    this.favorite,
    this.favoritesNum,
    this.imgList,
    this.imgNum,
    this.portrayPicId,
    this.picType,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('coverImg', this.coverImg)
      ..put('fakeFavoritesNum', this.fakeFavoritesNum)
      ..put('favorite', this.favorite)
      ..put('favoritesNum', this.favoritesNum)
      ..put('imgList', this.imgList)
      ..put('imgNum', this.imgNum)
      ..put('portrayPicId', this.portrayPicId)
      ..put('picType', this.picType)
      ..put('title', this.title);
  }

  PictureDetailModel.fromJson(Map<String, dynamic> json) {
    this.coverImg = json.asString('coverImg');
    this.fakeFavoritesNum = json.asInt('fakeFavoritesNum');
    this.favorite = json.asBool('favorite');
    this.favoritesNum = json.asInt('favoritesNum');
    this.imgList = json.asList<String>('imgList', null);
    this.imgNum = json.asInt('imgNum');
    this.portrayPicId = json.asInt('portrayPicId');
    this.picType = json.asInt('picType');
    this.title = json.asString('title');
  }

  static PictureDetailModel toBean(Map<String, dynamic> json) =>
      PictureDetailModel.fromJson(json);
}
