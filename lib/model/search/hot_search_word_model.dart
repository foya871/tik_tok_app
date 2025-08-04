import 'package:json2dart_safe/json2dart.dart';

class HotSearchWordModel {
  String? id;
  String? hotTitle;
  String? keyWord;
  int? searchNum;
  String? createdAt;
  String? updatedAt;

  HotSearchWordModel({
    this.id,
    this.hotTitle,
    this.keyWord,
    this.searchNum,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('hotTitle', hotTitle)
      ..put('keyWord', keyWord)
      ..put('searchNum', searchNum)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  HotSearchWordModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    hotTitle = json.asString('hotTitle');
    keyWord = json.asString('keyWord');
    searchNum = json.asInt('searchNum');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static HotSearchWordModel toBean(Map<String, dynamic> json) =>
      HotSearchWordModel.fromJson(json);
}
