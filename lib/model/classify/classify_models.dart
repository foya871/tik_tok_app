import 'package:json2dart_safe/json2dart.dart';

class ClassifyModel {
  final String classifyTitle;
  final int classifyId;

  ClassifyModel.empty() : this.fromJson({});

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle');

  static dynamic toBean(dynamic json) => ClassifyModel.fromJson(json);
}
