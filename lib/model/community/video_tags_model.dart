import 'package:json2dart_safe/json2dart.dart';

class VideoTagsModel {
  int? tagsId; //标签id
  String? tagsTitle; //标签名称
  bool? selected;

  VideoTagsModel({
    this.tagsId,
    this.tagsTitle,
    this.selected,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagsId', tagsId)
      ..put('tagsTitle', tagsTitle)
      ..put('selected', selected);
  }

  VideoTagsModel.fromJson(Map<String, dynamic> json) {
    tagsId = json.asInt('tagsId');
    tagsTitle = json.asString('tagsTitle');
    selected = json.asBool('selected');
  }

  static VideoTagsModel toBean(dynamic json) => VideoTagsModel.fromJson(json);
}
