import 'package:json2dart_safe/json2dart.dart';

class VideoClassifyModel {
  int? classifyId;
  String? classifyTitle;

  VideoClassifyModel({
    this.classifyId,
    this.classifyTitle,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId', classifyId)
      ..put('classifyTitle', classifyTitle);
  }

  VideoClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyId = json.asInt('classifyId');
    classifyTitle = json.asString('classifyTitle');
  }

  static VideoClassifyModel toBean(Map<String, dynamic> json) =>
      VideoClassifyModel.fromJson(json);
}
