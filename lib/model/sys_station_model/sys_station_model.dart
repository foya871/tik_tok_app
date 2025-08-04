import 'package:json2dart_safe/json2dart.dart';

class SysStationModel {
  String? id;
  int? stationId;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  int? sortNum;
  int? type;

  SysStationModel({
    this.id,
    this.stationId,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.sortNum,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('stationId', stationId)
      ..put('createdAt', createdAt?.toIso8601String())
      ..put('updatedAt', updatedAt?.toIso8601String())
      ..put('name', name)
      ..put('sortNum', sortNum)
      ..put('type', type);
  }

  SysStationModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    stationId = json.asInt('stationId');
    final createdAtStr = json.asString('createdAt');
    createdAt = createdAtStr != null ? DateTime.tryParse(createdAtStr) : null;
    final updatedAtStr = json.asString('updatedAt');
    updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) : null;
    name = json.asString('name');
    sortNum = json.asInt('sortNum');
    type = json.asInt('type');
  }

  static SysStationModel toBean(Map<String, dynamic> json) =>
      SysStationModel.fromJson(json);
}
