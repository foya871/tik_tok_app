import 'package:json2dart_safe/json2dart.dart';

class GetPromotionResp {
  final String domain;
  final String remark;

  GetPromotionResp.fromJson(Map<String, dynamic> json)
      : domain = json.asString('domain'),
        remark = json.asString('remark');

  static dynamic toBean(json) => GetPromotionResp.fromJson(json);
}

class GetShareLinkResp {
  final String linkText;
  final String url;

  GetShareLinkResp.fromJson(Map<String, dynamic> json)
      : linkText = json.asString('linkText'),
        url = json.asString('url');

  static dynamic toBean(dynamic json) => GetShareLinkResp.fromJson(json);
}
