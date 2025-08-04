import 'package:json2dart_safe/json2dart.dart';

class VideoTagCellModel {
  int? tagsId;
  String? tagsTitle;

  VideoTagCellModel({
    this.tagsId,
    this.tagsTitle,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagsId', tagsId)
      ..put('tagsTitle', tagsTitle);
  }

  VideoTagCellModel.fromJson(Map<String, dynamic> json) {
    tagsId = json.asInt('tagsId');
    tagsTitle = json.asString('tagsTitle');
  }

  static VideoTagCellModel toBean(Map<String, dynamic> json) =>
      VideoTagCellModel.fromJson(json);
}
