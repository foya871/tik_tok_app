import 'package:json2dart_safe/json2dart.dart';

class Classify {
  int? classifyId;
  String? classifyTitle;

  Classify({
    this.classifyId,
    this.classifyTitle,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId', classifyId)
      ..put('classifyTitle', classifyTitle);
  }

  Classify.fromJson(Map<String, dynamic> json) {
    classifyId = json.asInt('classifyId');
    classifyTitle = json.asString('classifyTitle');
  }

  static Classify toBean(Map<String, dynamic> json) => Classify.fromJson(json);
}
