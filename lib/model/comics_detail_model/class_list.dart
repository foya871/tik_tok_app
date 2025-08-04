import 'package:json2dart_safe/json2dart.dart';

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('title', title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    title = json.asString('title');
  }

  static ClassList toBean(Map<String, dynamic> json) =>
      ClassList.fromJson(json);
}
