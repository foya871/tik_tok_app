import 'dart:convert';

class RedEnvelopesRecordModel {
  final int? awardNum;
  final String? createdAt;
  final String? id;
  final String? logo;
  final String? nickName;
  final bool? officialUser;
  final int? quoteMsgId;
  final int? receiveUserId;
  final int? redEnvelopeType;
  final String? updatedAt;
  final int? userId;
  final VipCard? vipCard;
  final int? vipType;

  RedEnvelopesRecordModel({
    this.awardNum,
    this.createdAt,
    this.id,
    this.logo,
    this.nickName,
    this.officialUser,
    this.quoteMsgId,
    this.receiveUserId,
    this.redEnvelopeType,
    this.updatedAt,
    this.userId,
    this.vipCard,
    this.vipType,
  });

  RedEnvelopesRecordModel copyWith({
    int? awardNum,
    String? createdAt,
    String? id,
    String? logo,
    String? nickName,
    bool? officialUser,
    int? quoteMsgId,
    int? receiveUserId,
    int? redEnvelopeType,
    String? updatedAt,
    int? userId,
    VipCard? vipCard,
    int? vipType,
  }) {
    return RedEnvelopesRecordModel(
      awardNum: awardNum ?? this.awardNum,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      logo: logo ?? this.logo,
      nickName: nickName ?? this.nickName,
      officialUser: officialUser ?? this.officialUser,
      quoteMsgId: quoteMsgId ?? this.quoteMsgId,
      receiveUserId: receiveUserId ?? this.receiveUserId,
      redEnvelopeType: redEnvelopeType ?? this.redEnvelopeType,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      vipCard: vipCard ?? this.vipCard,
      vipType: vipType ?? this.vipType,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'awardNum': awardNum,
      'createdAt': createdAt,
      'id': id,
      'logo': logo,
      'nickName': nickName,
      'officialUser': officialUser,
      'quoteMsgId': quoteMsgId,
      'receiveUserId': receiveUserId,
      'redEnvelopeType': redEnvelopeType,
      'updatedAt': updatedAt,
      'userId': userId,
      'vipCard': vipCard?.toMap(),
      'vipType': vipType,
    };
  }

  factory RedEnvelopesRecordModel.fromMap(Map<String, dynamic> map) {
    return RedEnvelopesRecordModel(
      awardNum: map['awardNum']?.toInt(),
      createdAt: map['createdAt'] as String?,
      id: map['id'] as String?,
      logo: map['logo'] as String?,
      nickName: map['nickName'] as String?,
      officialUser: map['officialUser'] as bool?,
      quoteMsgId: map['quoteMsgId']?.toInt(),
      receiveUserId: map['receiveUserId']?.toInt(),
      redEnvelopeType: map['redEnvelopeType']?.toInt(),
      updatedAt: map['updatedAt'] as String?,
      userId: map['userId']?.toInt(),
      vipCard: map['vipCard'] != null ? VipCard.fromMap(map['vipCard']) : null,
      vipType: map['vipType']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory RedEnvelopesRecordModel.fromJson(String source) =>
      RedEnvelopesRecordModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'RedEnvelopesRecordModel(awardNum: $awardNum, createdAt: $createdAt, id: $id, logo: $logo, nickName: $nickName, officialUser: $officialUser, quoteMsgId: $quoteMsgId, receiveUserId: $receiveUserId, redEnvelopeType: $redEnvelopeType, updatedAt: $updatedAt, userId: $userId, vipCard: $vipCard, vipType: $vipType)';
  }

  @override
  bool operator ==(covariant RedEnvelopesRecordModel other) {
    if (identical(this, other)) return true;

    return other.awardNum == awardNum &&
        other.createdAt == createdAt &&
        other.id == id &&
        other.logo == logo &&
        other.nickName == nickName &&
        other.officialUser == officialUser &&
        other.quoteMsgId == quoteMsgId &&
        other.receiveUserId == receiveUserId &&
        other.redEnvelopeType == redEnvelopeType &&
        other.updatedAt == updatedAt &&
        other.userId == userId &&
        other.vipCard == vipCard &&
        other.vipType == vipType;
  }

  @override
  int get hashCode {
    return awardNum.hashCode ^
        createdAt.hashCode ^
        id.hashCode ^
        logo.hashCode ^
        nickName.hashCode ^
        officialUser.hashCode ^
        quoteMsgId.hashCode ^
        receiveUserId.hashCode ^
        redEnvelopeType.hashCode ^
        updatedAt.hashCode ^
        userId.hashCode ^
        vipCard.hashCode ^
        vipType.hashCode;
  }
}

class VipCard {
  final int? cardId;
  final String? cardName;

  VipCard({
    this.cardId,
    this.cardName,
  });

  VipCard copyWith({
    int? cardId,
    String? cardName,
  }) {
    return VipCard(
      cardId: cardId ?? this.cardId,
      cardName: cardName ?? this.cardName,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cardId': cardId,
      'cardName': cardName,
    };
  }

  factory VipCard.fromMap(Map<String, dynamic> map) {
    return VipCard(
      cardId: map['cardId']?.toInt(),
      cardName: map['cardName'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory VipCard.fromJson(String source) =>
      VipCard.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'VipCard(cardId: $cardId, cardName: $cardName)';

  @override
  bool operator ==(covariant VipCard other) {
    if (identical(this, other)) return true;

    return other.cardId == cardId && other.cardName == cardName;
  }

  @override
  int get hashCode => cardId.hashCode ^ cardName.hashCode;
}
