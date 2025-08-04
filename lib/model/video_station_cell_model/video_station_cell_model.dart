import 'package:json2dart_safe/json2dart.dart';

import 'av_video_list.dart';
import 'video_list.dart';

class VideoStationCellModel {
  List<AvVideoList>? avVideoList;
  int? stationId;
  String? stationName;
  int? stationVideoType;
  int? type;
  int? videoDisplayQuantity;
  List<VideoList>? videoList;

  VideoStationCellModel({
    this.avVideoList,
    this.stationId,
    this.stationName,
    this.stationVideoType,
    this.type,
    this.videoDisplayQuantity,
    this.videoList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('avVideoList', avVideoList?.map((e) => e.toJson()).toList())
      ..put('stationId', stationId)
      ..put('stationName', stationName)
      ..put('stationVideoType', stationVideoType)
      ..put('type', type)
      ..put('videoDisplayQuantity', videoDisplayQuantity)
      ..put('videoList', videoList?.map((e) => e.toJson()).toList());
  }

  VideoStationCellModel.fromJson(Map<String, dynamic> json) {
    avVideoList = json
        .asList('avVideoList')
        ?.map((e) => AvVideoList.fromJson(e))
        .toList();
    stationId = json.asInt('stationId');
    stationName = json.asString('stationName');
    stationVideoType = json.asInt('stationVideoType');
    type = json.asInt('type');
    videoDisplayQuantity = json.asInt('videoDisplayQuantity');
    videoList =
        json.asList('videoList')?.map((e) => VideoList.fromJson(e)).toList();
  }

  static VideoStationCellModel toBean(Map<String, dynamic> json) =>
      VideoStationCellModel.fromJson(json);
}
