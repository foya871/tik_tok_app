import 'dart:convert';
import 'package:flutter/foundation.dart';

class GameListModel {
  final bool? buyCheat;
  final bool? buyGame;
  final int? buyNum;
  final String? cheatNum;
  final int? cheatNumPrice;
  final String? coverPicture;
  final String? downUrl;
  final List<int>? gameCollectionIds;
  final int? gameId;
  final String? gameIntroduction;
  final int? gameLastVersion;
  final String? gameName;
  final int? gameOldVersion;
  final int? hostType;
  final bool? ifBuyLastVersion;
  final String? newDownUrl;
  final String? newPcDownUrl;
  final int? newPriceGold;
  final String? pcDownUrl;
  final int? priceGold;
  final List<String>? publicityList;
  final String? tag;
  final bool? updateVersion;

  GameListModel({
    this.buyCheat,
    this.buyGame,
    this.buyNum,
    this.cheatNum,
    this.cheatNumPrice,
    this.coverPicture,
    this.downUrl,
    this.gameCollectionIds,
    this.gameId,
    this.gameIntroduction,
    this.gameLastVersion,
    this.gameName,
    this.gameOldVersion,
    this.hostType,
    this.ifBuyLastVersion,
    this.newDownUrl,
    this.newPcDownUrl,
    this.newPriceGold,
    this.pcDownUrl,
    this.priceGold,
    this.publicityList,
    this.tag,
    this.updateVersion,
  });

  GameListModel copyWith({
    bool? buyCheat,
    bool? buyGame,
    int? buyNum,
    String? cheatNum,
    int? cheatNumPrice,
    String? coverPicture,
    String? downUrl,
    List<int>? gameCollectionIds,
    int? gameId,
    String? gameIntroduction,
    int? gameLastVersion,
    String? gameName,
    int? gameOldVersion,
    int? hostType,
    bool? ifBuyLastVersion,
    String? newDownUrl,
    String? newPcDownUrl,
    int? newPriceGold,
    String? pcDownUrl,
    int? priceGold,
    List<String>? publicityList,
    String? tag,
    bool? updateVersion,
  }) {
    return GameListModel(
      buyCheat: buyCheat ?? this.buyCheat,
      buyGame: buyGame ?? this.buyGame,
      buyNum: buyNum ?? this.buyNum,
      cheatNum: cheatNum ?? this.cheatNum,
      cheatNumPrice: cheatNumPrice ?? this.cheatNumPrice,
      coverPicture: coverPicture ?? this.coverPicture,
      downUrl: downUrl ?? this.downUrl,
      gameCollectionIds: gameCollectionIds ?? this.gameCollectionIds,
      gameId: gameId ?? this.gameId,
      gameIntroduction: gameIntroduction ?? this.gameIntroduction,
      gameLastVersion: gameLastVersion ?? this.gameLastVersion,
      gameName: gameName ?? this.gameName,
      gameOldVersion: gameOldVersion ?? this.gameOldVersion,
      hostType: hostType ?? this.hostType,
      ifBuyLastVersion: ifBuyLastVersion ?? this.ifBuyLastVersion,
      newDownUrl: newDownUrl ?? this.newDownUrl,
      newPcDownUrl: newPcDownUrl ?? this.newPcDownUrl,
      newPriceGold: newPriceGold ?? this.newPriceGold,
      pcDownUrl: pcDownUrl ?? this.pcDownUrl,
      priceGold: priceGold ?? this.priceGold,
      publicityList: publicityList ?? this.publicityList,
      tag: tag ?? this.tag,
      updateVersion: updateVersion ?? this.updateVersion,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buyCheat': buyCheat,
      'buyGame': buyGame,
      'buyNum': buyNum,
      'cheatNum': cheatNum,
      'cheatNumPrice': cheatNumPrice,
      'coverPicture': coverPicture,
      'downUrl': downUrl,
      'gameCollectionIds': gameCollectionIds,
      'gameId': gameId,
      'gameIntroduction': gameIntroduction,
      'gameLastVersion': gameLastVersion,
      'gameName': gameName,
      'gameOldVersion': gameOldVersion,
      'hostType': hostType,
      'ifBuyLastVersion': ifBuyLastVersion,
      'newDownUrl': newDownUrl,
      'newPcDownUrl': newPcDownUrl,
      'newPriceGold': newPriceGold,
      'pcDownUrl': pcDownUrl,
      'priceGold': priceGold,
      'publicityList': publicityList,
      'tag': tag,
      'updateVersion': updateVersion,
    };
  }

  // 工厂方法添加空值安全和类型转换保护
  factory GameListModel.fromMap(Map<String, dynamic> map) {
    return GameListModel(
      buyCheat: map['buyCheat'] as bool?,
      buyGame: map['buyGame'] as bool?,
      buyNum: (map['buyNum'] as num?)?.toInt(),
      cheatNum: map['cheatNum'] as String?,
      cheatNumPrice: (map['cheatNumPrice'] as num?)?.toInt(),
      coverPicture: map['coverPicture'] as String?,
      downUrl: map['downUrl'] as String?,
      gameCollectionIds: map['gameCollectionIds'] != null
          ? List<int>.from(map['gameCollectionIds'] as List)
          : null,
      gameId: (map['gameId'] as num?)?.toInt(),
      gameIntroduction: map['gameIntroduction'] as String?,
      gameLastVersion: (map['gameLastVersion'] as num?)?.toInt(),
      gameName: map['gameName'] as String?,
      gameOldVersion: (map['gameOldVersion'] as num?)?.toInt(),
      hostType: (map['hostType'] as num?)?.toInt(),
      ifBuyLastVersion: map['ifBuyLastVersion'] as bool?,
      newDownUrl: map['newDownUrl'] as String?,
      newPcDownUrl: map['newPcDownUrl'] as String?,
      newPriceGold: (map['newPriceGold'] as num?)?.toInt(),
      pcDownUrl: map['pcDownUrl'] as String?,
      priceGold: (map['priceGold'] as num?)?.toInt(),
      publicityList: map['publicityList'] != null
          ? List<String>.from(map['publicityList'] as List)
          : null,
      tag: map['tag'] as String?,
      updateVersion: map['updateVersion'] as bool?,
    );
  }

  String toJson() => json.encode(toMap());

  factory GameListModel.fromJson(String source) =>
      GameListModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GameListModel('
        'buyCheat: $buyCheat, '
        'buyGame: $buyGame, '
        'buyNum: $buyNum, '
        'cheatNum: $cheatNum, '
        'cheatNumPrice: $cheatNumPrice, '
        'coverPicture: $coverPicture, '
        'downUrl: $downUrl, '
        'gameCollectionIds: $gameCollectionIds, '
        'gameId: $gameId, '
        'gameIntroduction: $gameIntroduction, '
        'gameLastVersion: $gameLastVersion, '
        'gameName: $gameName, '
        'gameOldVersion: $gameOldVersion, '
        'hostType: $hostType, '
        'ifBuyLastVersion: $ifBuyLastVersion, '
        'newDownUrl: $newDownUrl, '
        'newPcDownUrl: $newPcDownUrl, '
        'newPriceGold: $newPriceGold, '
        'pcDownUrl: $pcDownUrl, '
        'priceGold: $priceGold, '
        'publicityList: $publicityList, '
        'tag: $tag, '
        'updateVersion: $updateVersion)';
  }

  // 重写相等判断，处理空值
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GameListModel &&
        other.buyCheat == buyCheat &&
        other.buyGame == buyGame &&
        other.buyNum == buyNum &&
        other.cheatNum == cheatNum &&
        other.cheatNumPrice == cheatNumPrice &&
        other.coverPicture == coverPicture &&
        other.downUrl == downUrl &&
        listEquals(other.gameCollectionIds, gameCollectionIds) &&
        other.gameId == gameId &&
        other.gameIntroduction == gameIntroduction &&
        other.gameLastVersion == gameLastVersion &&
        other.gameName == gameName &&
        other.gameOldVersion == gameOldVersion &&
        other.hostType == hostType &&
        other.ifBuyLastVersion == ifBuyLastVersion &&
        other.newDownUrl == newDownUrl &&
        other.newPcDownUrl == newPcDownUrl &&
        other.newPriceGold == newPriceGold &&
        other.pcDownUrl == pcDownUrl &&
        other.priceGold == priceGold &&
        listEquals(other.publicityList, publicityList) &&
        other.tag == tag &&
        other.updateVersion == updateVersion;
  }

  // 重写哈希码，处理空值
  @override
  int get hashCode {
    return Object.hashAll([
      buyCheat,
      buyGame,
      buyNum,
      cheatNum,
      cheatNumPrice,
      coverPicture,
      downUrl,
      gameCollectionIds,
      gameId,
      gameIntroduction,
      gameLastVersion,
      gameName,
      gameOldVersion,
      hostType,
      ifBuyLastVersion,
      newDownUrl,
      newPcDownUrl,
      newPriceGold,
      pcDownUrl,
      priceGold,
      publicityList,
      tag,
      updateVersion,
    ]);
  }
}
