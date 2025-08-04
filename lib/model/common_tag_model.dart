import 'package:json2dart_safe/json2dart.dart';

class CommonTagModel {
  int? tagId;
  String? title;

  CommonTagModel({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagId', tagId)
      ..put('title', title);
  }

  CommonTagModel.fromJson(Map<String, dynamic> json) {
    tagId = json.asInt('tagId');
    title = json.asString('title');
  }
}
