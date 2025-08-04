/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-10 18:59:36
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-31 19:36:50
 * @FilePath: /tik_tok_app/lib/src/model/comics/comics_chapter.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ComicsChapterModel {
  bool? canWatch;
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  String? domain;
  List<String>? imgList;
  String? info;
  int? reasonType;
  String? updatedAt;
  int? userId;
  int? price;
  int? watchCondition;

  ComicsChapterModel(
      {this.canWatch,
      this.chapterId,
      this.chapterNum,
      this.chapterTitle,
      this.comicsId,
      this.coverImg,
      this.createdAt,
      this.domain,
      this.imgList,
      this.info,
      this.reasonType,
      this.updatedAt,
      this.userId,
      this.watchCondition,
      this.price});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('canWatch', canWatch)
      ..put('chapterId', chapterId)
      ..put('chapterNum', chapterNum)
      ..put('chapterTitle', chapterTitle)
      ..put('comicsId', comicsId)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('domain', domain)
      ..put('imgList', imgList)
      ..put('info', info)
      ..put('reasonType', reasonType)
      ..put('updatedAt', updatedAt)
      ..put('userId', userId)
      ..put('price', price)
      ..put('watchCondition', watchCondition);
  }

  ComicsChapterModel.fromJson(Map<String, dynamic> json) {
    canWatch = json.asBool('canWatch');
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    comicsId = json.asInt('comicsId');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    domain = json.asString('domain');
    imgList = json.asList<String>('imgList', null);
    info = json.asString('info');
    reasonType = json.asInt('reasonType');
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
    price = json.asInt('price');
    watchCondition = json.asInt('watchCondition');
  }

  static ComicsChapterModel toBean(Map<String, dynamic> json) =>
      ComicsChapterModel.fromJson(json);
}
