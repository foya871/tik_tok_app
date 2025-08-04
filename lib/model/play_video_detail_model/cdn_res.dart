import 'package:json2dart_safe/json2dart.dart';

class CdnRes {
  String? id;
  String? line;
  dynamic mark;
  dynamic vip;

  CdnRes({
    this.id,
    this.line,
    this.mark,
    this.vip,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark)
      ..put('vip', vip);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json['mark'];
    vip = json['vip'];
  }

  static CdnRes toBean(Map<String, dynamic> json) => CdnRes.fromJson(json);
}
