import 'package:json2dart_safe/json2dart.dart';

class CollectionCellModel {
  int? choiceId;
  String? choiceTitle;
  String? coverImg;
  int? videoNum;
  int? incomeCount;
  int? watchNum;
  int? favorites;
  String? lastUpdateWorkAt;

  CollectionCellModel({
    this.choiceId,
    this.choiceTitle,
    this.coverImg,
    this.videoNum,
    this.incomeCount,
    this.watchNum,
    this.favorites,
    this.lastUpdateWorkAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('choiceId', choiceId)
      ..put('choiceTitle', choiceTitle)
      ..put('coverImg', coverImg)
      ..put('videoNum', videoNum)
      ..put('incomeCount', incomeCount)
      ..put('watchNum', watchNum)
      ..put('favorites', favorites)
      ..put('lastUpdateWorkAt', lastUpdateWorkAt);
  }

  CollectionCellModel.fromJson(Map<String, dynamic> json) {
    choiceId = json.asInt('choiceId');
    choiceTitle = json.asString('choiceTitle');
    coverImg = json.asString('coverImg');
    videoNum = json.asInt('videoNum');
    incomeCount = json.asInt('incomeCount');
    watchNum = json.asInt('watchNum');
    favorites = json.asInt('favorites');
    lastUpdateWorkAt = json.asString('lastUpdateWorkAt');
  }

  static CollectionCellModel toBean(Map<String, dynamic> json) =>
      CollectionCellModel.fromJson(json);
}
