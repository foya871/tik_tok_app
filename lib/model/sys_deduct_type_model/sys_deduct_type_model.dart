import 'package:json2dart_safe/json2dart.dart';

class SysDeductTypeModel {
  String? actUrl;
  int? countDown;
  String? coverPicture;
  int? jumpType;
  String? popupImg;

  SysDeductTypeModel({
    this.actUrl,
    this.countDown,
    this.coverPicture,
    this.jumpType,
    this.popupImg,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('actUrl', actUrl)
      ..put('countDown', countDown)
      ..put('coverPicture', coverPicture)
      ..put('jumpType', jumpType)
      ..put('popupImg', popupImg);
  }

  SysDeductTypeModel.fromJson(Map<String, dynamic> json) {
    actUrl = json.asString('actUrl');
    countDown = json.asInt('countDown');
    coverPicture = json.asString('coverPicture');
    jumpType = json.asInt('jumpType');
    popupImg = json.asString('popupImg');
  }

  static SysDeductTypeModel toBean(Map<String, dynamic> json) =>
      SysDeductTypeModel.fromJson(json);
}
