import 'package:json2dart_safe/json2dart.dart';

class FansClubModel {
  int? bloggerId;
  String? bloggerLogo;
  String? bloggerName;

  FansClubModel({
    this.bloggerId,
    this.bloggerLogo,
    this.bloggerName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('bloggerId', bloggerId)
      ..put('bloggerLogo', bloggerLogo)
      ..put('bloggerName', bloggerName);
  }

  FansClubModel.fromJson(Map<String, dynamic> json) {
    bloggerId = json.asInt('bloggerId');
    bloggerLogo = json.asString('bloggerLogo');
    bloggerName = json.asString('bloggerName');
  }

  static FansClubModel toBean(Map<String, dynamic> json) =>
      FansClubModel.fromJson(json);
}
