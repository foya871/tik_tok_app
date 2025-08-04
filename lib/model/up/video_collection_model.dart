import 'dart:convert';

class VideoCollectionModel {
  final int? choiceId;
  final String? choiceTitle;
  final String? coverImg;
  final int? favorites;
  final int? incomeCount;
  final String? lastUpdateWorkAt;
  final int? videoNum;
  final int? watchNum;

  VideoCollectionModel({
    this.choiceId,
    this.choiceTitle,
    this.coverImg,
    this.favorites,
    this.incomeCount,
    this.lastUpdateWorkAt,
    this.videoNum,
    this.watchNum,
  });

  VideoCollectionModel copyWith({
    int? choiceId,
    String? choiceTitle,
    String? coverImg,
    int? favorites,
    int? incomeCount,
    String? lastUpdateWorkAt,
    int? videoNum,
    int? watchNum,
  }) {
    return VideoCollectionModel(
      choiceId: choiceId ?? this.choiceId,
      choiceTitle: choiceTitle ?? this.choiceTitle,
      coverImg: coverImg ?? this.coverImg,
      favorites: favorites ?? this.favorites,
      incomeCount: incomeCount ?? this.incomeCount,
      lastUpdateWorkAt: lastUpdateWorkAt ?? this.lastUpdateWorkAt,
      videoNum: videoNum ?? this.videoNum,
      watchNum: watchNum ?? this.watchNum,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'choiceId': choiceId,
      'choiceTitle': choiceTitle,
      'coverImg': coverImg,
      'favorites': favorites,
      'incomeCount': incomeCount,
      'lastUpdateWorkAt': lastUpdateWorkAt,
      'videoNum': videoNum,
      'watchNum': watchNum,
    };
  }

  factory VideoCollectionModel.fromMap(Map<String, dynamic> map) {
    return VideoCollectionModel(
      choiceId: map['choiceId']?.toInt(),
      choiceTitle: map['choiceTitle'],
      coverImg: map['coverImg'],
      favorites: map['favorites']?.toInt(),
      incomeCount: map['incomeCount']?.toInt(),
      lastUpdateWorkAt: map['lastUpdateWorkAt'],
      videoNum: map['videoNum']?.toInt(),
      watchNum: map['watchNum']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory VideoCollectionModel.fromJson(String source) =>
      VideoCollectionModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'VideoCollectionModel(choiceId: $choiceId, choiceTitle: $choiceTitle, coverImg: $coverImg, favorites: $favorites, incomeCount: $incomeCount, lastUpdateWorkAt: $lastUpdateWorkAt, videoNum: $videoNum, watchNum: $watchNum)';
  }

  @override
  bool operator ==(covariant VideoCollectionModel other) {
    if (identical(this, other)) return true;

    return other.choiceId == choiceId &&
        other.choiceTitle == choiceTitle &&
        other.coverImg == coverImg &&
        other.favorites == favorites &&
        other.incomeCount == incomeCount &&
        other.lastUpdateWorkAt == lastUpdateWorkAt &&
        other.videoNum == videoNum &&
        other.watchNum == watchNum;
  }

  @override
  int get hashCode {
    return choiceId.hashCode ^
        choiceTitle.hashCode ^
        coverImg.hashCode ^
        favorites.hashCode ^
        incomeCount.hashCode ^
        lastUpdateWorkAt.hashCode ^
        videoNum.hashCode ^
        watchNum.hashCode;
  }
}
