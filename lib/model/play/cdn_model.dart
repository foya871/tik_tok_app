import 'package:json2dart_safe/json2dart.dart';

class CdnRsp {
  final String id;
  final String line;
  final String mark;
  final bool vip;

  bool get isEmpty => id.isEmpty;

  CdnRsp.empty() : this.fromJson({});

  CdnRsp.fromJson(Map<String, dynamic> json)
      : id = json.asString('id'),
        line = json.asString('line'),
        mark = json.asString('mark'),
        vip = json.asBool('vip');

  static dynamic toBean(dynamic json) => CdnRsp.fromJson(json);
}
