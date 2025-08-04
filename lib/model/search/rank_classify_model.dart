import 'package:json2dart_safe/json2dart.dart';

class RankClassifyModel {
  String? title;
  int? type;

  RankClassifyModel({
    this.title,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('title', title)
      ..put('type', type);
  }

  RankClassifyModel.fromJson(Map<String, dynamic> json) {
    title = json.asString('title');
    type = json.asInt('type');
  }

  static RankClassifyModel toBean(Map<String, dynamic> json) =>
      RankClassifyModel.fromJson(json);
}
