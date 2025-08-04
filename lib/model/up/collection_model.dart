import 'package:json2dart_safe/json2dart.dart';

class CollectionModel {
  int? choiceId;
  String? choiceTitle;
  String? coverImg;
  String? detailCoverImg;
  int? videoNum;
  int? incomeCount;
  int? watchNum;
  int? favorites;
  Creator? creator;
  bool? hasBuy;
  bool? favorite;
  String? expiredTime;
  List<ChoicePrices>? choicePrices;

  CollectionModel({
    this.choiceId,
    this.choiceTitle,
    this.coverImg,
    this.detailCoverImg,
    this.videoNum,
    this.incomeCount,
    this.watchNum,
    this.favorites,
    this.creator,
    this.hasBuy,
    this.favorite,
    this.expiredTime,
    this.choicePrices,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('choiceId', choiceId)
      ..put('choiceTitle', choiceTitle)
      ..put('coverImg', coverImg)
      ..put('detailCoverImg', detailCoverImg)
      ..put('videoNum', videoNum)
      ..put('incomeCount', incomeCount)
      ..put('watchNum', watchNum)
      ..put('favorites', favorites)
      ..put('creator', creator?.toJson())
      ..put('hasBuy', hasBuy)
      ..put('favorite', favorite)
      ..put('expiredTime', expiredTime)
      ..put('choicePrices', choicePrices?.map((v) => v.toJson()).toList());
  }

  CollectionModel.fromJson(Map<String, dynamic> json) {
    choiceId = json.asInt('choiceId');
    choiceTitle = json.asString('choiceTitle');
    coverImg = json.asString('coverImg');
    detailCoverImg = json.asString('detailCoverImg');
    videoNum = json.asInt('videoNum');
    incomeCount = json.asInt('incomeCount');
    watchNum = json.asInt('watchNum');
    favorites = json.asInt('favorites');
    creator = json.asBean(
        'creator', (v) => Creator.fromJson(v as Map<String, dynamic>));
    hasBuy = json.asBool('hasBuy');
    favorite = json.asBool('favorite');
    expiredTime = json.asString('expiredTime');
    choicePrices = json.asList<ChoicePrices>('choicePrices',
        (v) => ChoicePrices.fromJson(v as Map<String, dynamic>));
  }

  static CollectionModel toBean(Map<String, dynamic> json) =>
      CollectionModel.fromJson(json);
}

class Creator {
  int? userId;
  String? nickName;
  String? logo;
  int? vipType;

  Creator({
    this.userId,
    this.nickName,
    this.logo,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('vipType', vipType);
  }

  Creator.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    vipType = json.asInt('vipType');
  }
}

class ChoicePrices {
  String? id;
  int? choiceId;
  String? choiceTitle;
  int? choiceCardId;
  String? choiceCardName;
  String? icon;
  int? price;
  String? createdAt;
  String? updatedAt;

  ChoicePrices({
    this.id,
    this.choiceId,
    this.choiceTitle,
    this.choiceCardId,
    this.choiceCardName,
    this.icon,
    this.price,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('choiceId', choiceId)
      ..put('choiceTitle', choiceTitle)
      ..put('choiceCardId', choiceCardId)
      ..put('choiceCardName', choiceCardName)
      ..put('icon', icon)
      ..put('price', price)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  ChoicePrices.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    choiceId = json.asInt('choiceId');
    choiceTitle = json.asString('choiceTitle');
    choiceCardId = json.asInt('choiceCardId');
    choiceCardName = json.asString('choiceCardName');
    icon = json.asString('icon');
    price = json.asInt('price');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }
}
