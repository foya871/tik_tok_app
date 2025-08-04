import 'package:json2dart_safe/json2dart.dart';

class Anchor {
  int? anchorId;
  String? anchorLogo;
  String? anchorName;

  Anchor({
    this.anchorId,
    this.anchorLogo,
    this.anchorName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('anchorId', anchorId)
      ..put('anchorLogo', anchorLogo)
      ..put('anchorName', anchorName);
  }

  Anchor.fromJson(Map<String, dynamic> json) {
    anchorId = json.asInt('anchorId');
    anchorLogo = json.asString('anchorLogo');
    anchorName = json.asString('anchorName');
  }

  static Anchor toBean(Map<String, dynamic> json) => Anchor.fromJson(json);
}
