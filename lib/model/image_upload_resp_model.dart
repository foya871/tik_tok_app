import 'package:json2dart_safe/json2dart.dart';

class ImageUploadRspModel {
  String? domain;
  String? path;
  String? fileName;

  ImageUploadRspModel({
    this.domain,
    this.path,
    this.fileName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('domain', domain)
      ..put('path', path)
      ..put('fileName', fileName);
  }

  ImageUploadRspModel.fromJson(Map<String, dynamic> json) {
    domain = json.asString('domain');
    path = json.asString('path');
    fileName = json.asString('fileName');
  }

  static ImageUploadRspModel toBean(Map<String, dynamic> json) =>
      ImageUploadRspModel.fromJson(json);
}
