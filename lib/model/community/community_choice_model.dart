import 'package:json2dart_safe/json2dart.dart';

// 用不了那么多参数 放弃 =>改用 CollectionCellModel
class CommunityChoiceModel {
  int? choiceId;
  String? choiceTitle;
  String? coverImg;
  String? createdAt;
  Creator? creator;
  String? detailCoverImg;
  int? favorites;
  String? id;
  double? income;
  int? incomeCount;
  String? lastUpdateWorkAt;
  int? sortNum;
  String? updatedAt;
  int? videoNum;
  int? watchNum;

  CommunityChoiceModel({
    this.choiceId,
    this.choiceTitle,
    this.coverImg,
    this.createdAt,
    this.creator,
    this.detailCoverImg,
    this.favorites,
    this.id,
    this.income,
    this.incomeCount,
    this.lastUpdateWorkAt,
    this.sortNum,
    this.updatedAt,
    this.videoNum,
    this.watchNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('choiceId', choiceId)
      ..put('choiceTitle', choiceTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('creator', creator?.toJson())
      ..put('detailCoverImg', detailCoverImg)
      ..put('favorites', favorites)
      ..put('id', id)
      ..put('income', income)
      ..put('incomeCount', incomeCount)
      ..put('lastUpdateWorkAt', lastUpdateWorkAt)
      ..put('sortNum', sortNum)
      ..put('updatedAt', updatedAt)
      ..put('videoNum', videoNum)
      ..put('watchNum', watchNum);
  }

  CommunityChoiceModel.fromJson(Map<String, dynamic> json) {
    choiceId = json.asInt('choiceId');
    choiceTitle = json.asString('choiceTitle');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    creator = json.asBean('creator', (v) => Creator.fromJson(v));
    detailCoverImg = json.asString('detailCoverImg');
    favorites = json.asInt('favorites');
    id = json.asString('id');
    income = json.asDouble('income');
    incomeCount = json.asInt('incomeCount');
    lastUpdateWorkAt = json.asString('lastUpdateWorkAt');
    sortNum = json.asInt('sortNum');
    updatedAt = json.asString('updatedAt');
    videoNum = json.asInt('videoNum');
    watchNum = json.asInt('watchNum');
  }

  static CommunityChoiceModel toBean(Map<String, dynamic> json) =>
      CommunityChoiceModel.fromJson(json);
}

class Creator {
  String? logo;
  String? nickName;
  int? userId;
  int? vipType;

  Creator({
    this.logo,
    this.nickName,
    this.userId,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId)
      ..put('vipType', vipType);
  }

  Creator.fromJson(Map<dynamic, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    vipType = json.asInt('vipType');
  }
}
