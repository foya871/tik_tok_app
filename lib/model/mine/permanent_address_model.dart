import 'package:json2dart_safe/json2dart.dart';

class PermanentAddressModel {
  String? createdAt;
  String? domain;
  String? id;
  String? lineDesc;
  bool? status;
  String? updatedAt;

  PermanentAddressModel({
    this.createdAt,
    this.domain,
    this.id,
    this.lineDesc,
    this.status,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('domain', domain)
      ..put('id', id)
      ..put('lineDesc', lineDesc)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  PermanentAddressModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    domain = json.asString('domain');
    id = json.asString('id');
    lineDesc = json.asString('lineDesc');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }

  static PermanentAddressModel toBean(Map<String, dynamic> json) =>
      PermanentAddressModel.fromJson(json);
}
