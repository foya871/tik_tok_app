import 'package:json2dart_safe/json2dart.dart';

class TagsModel {
  final String icon;
  final String tagsTitle;
  final bool vipOnly;

  TagsModel.empty() : this.fromJson({});

  TagsModel.all()
      : icon = '',
        tagsTitle = '',
        vipOnly = false;

  TagsModel.fromJson(Map<String, dynamic> json)
      : icon = json.asString('icon', ''),
        tagsTitle = json.asString('tagsTitle', ''),
        vipOnly = json.asBool('vipOnly', false);

  static dynamic toBean(dynamic json) => TagsModel.fromJson(json);
}
