import 'package:json2dart_safe/json2dart.dart';

class ConnotationModel {
  String? checkAt;
  int? connotationId;
  String? coverImg;
  String? summary;
  String? title;

  ConnotationModel({
    this.checkAt,
    this.connotationId,
    this.coverImg,
    this.summary,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('checkAt', checkAt)
      ..put('connotationId', connotationId)
      ..put('coverImg', coverImg)
      ..put('summary', summary)
      ..put('title', title);
  }

  ConnotationModel.fromJson(Map<String, dynamic> json) {
    checkAt = json.asString('checkAt');
    connotationId = json.asInt('connotationId');
    coverImg = json.asString('coverImg');
    summary = json.asString('summary');
    title = json.asString('title');
  }

  static ConnotationModel toBean(Map<String, dynamic> json) =>
      ConnotationModel.fromJson(json);
}
