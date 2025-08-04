import 'dart:convert';
import 'package:flutter/foundation.dart';

class SendingMessageModel {
  int? msgId;
  int? awardNum;
  String? content;
  List<String>? imgs;
  int? msgType;
  int? quoteMsgId;
  int? redEnvelopeNum;
  int? redEnvelopeType;
  int? roomId;
  VipCard? vipCard;

  SendingMessageModel({
    this.msgId,
    this.awardNum,
    this.content,
    this.imgs,
    this.msgType,
    this.quoteMsgId,
    this.redEnvelopeNum,
    this.redEnvelopeType,
    this.roomId,
    this.vipCard,
  });

  SendingMessageModel copyWith({
    int? msgId,
    int? awardNum,
    String? content,
    List<String>? imgs,
    int? msgType,
    int? quoteMsgId,
    int? redEnvelopeNum,
    int? redEnvelopeType,
    int? roomId,
    VipCard? vipCard,
  }) {
    return SendingMessageModel(
      msgId: msgId ?? this.msgId,
      awardNum: awardNum ?? this.awardNum,
      content: content ?? this.content,
      imgs: imgs ?? this.imgs,
      msgType: msgType ?? this.msgType,
      quoteMsgId: quoteMsgId ?? this.quoteMsgId,
      redEnvelopeNum: redEnvelopeNum ?? this.redEnvelopeNum,
      redEnvelopeType: redEnvelopeType ?? this.redEnvelopeType,
      roomId: roomId ?? this.roomId,
      vipCard: vipCard ?? this.vipCard,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'awardNum': awardNum,
      'content': content,
      'imgs': imgs,
      'msgType': msgType,
      'quoteMsgId': quoteMsgId,
      'redEnvelopeNum': redEnvelopeNum,
      'redEnvelopeType': redEnvelopeType,
      'roomId': roomId,
      'vipCard': vipCard?.toMap(),
    };
  }

  factory SendingMessageModel.fromMap(Map<String, dynamic> map) {
    return SendingMessageModel(
      awardNum: map['awardNum'],
      content: map['content'],
      imgs: map['imgs'] != null ? List<String>.from(map['imgs']) : null,
      msgType: map['msgType'],
      quoteMsgId: map['quoteMsgId'],
      redEnvelopeNum: map['redEnvelopeNum'],
      redEnvelopeType: map['redEnvelopeType'],
      roomId: map['roomId'],
      vipCard: map['vipCard'] != null ? VipCard.fromMap(map['vipCard']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SendingMessageModel.fromJson(String source) =>
      SendingMessageModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'SendingMessageModel(awardNum: $awardNum, content: $content, imgs: $imgs, msgType: $msgType, quoteMsgId: $quoteMsgId, redEnvelopeNum: $redEnvelopeNum, redEnvelopeType: $redEnvelopeType, roomId: $roomId, vipCard: $vipCard)';
  }

  @override
  bool operator ==(covariant SendingMessageModel other) {
    if (identical(this, other)) return true;

    return other.awardNum == awardNum &&
        other.content == content &&
        listEquals(other.imgs, imgs) &&
        other.msgType == msgType &&
        other.quoteMsgId == quoteMsgId &&
        other.redEnvelopeNum == redEnvelopeNum &&
        other.redEnvelopeType == redEnvelopeType &&
        other.roomId == roomId &&
        other.vipCard == vipCard;
  }

  @override
  int get hashCode {
    return awardNum.hashCode ^
        content.hashCode ^
        imgs.hashCode ^
        msgType.hashCode ^
        quoteMsgId.hashCode ^
        redEnvelopeNum.hashCode ^
        redEnvelopeType.hashCode ^
        roomId.hashCode ^
        vipCard.hashCode;
  }
}

class VipCard {
  int? cardId;
  String? cardName;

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
      cardId: map['cardId'],
      cardName: map['cardName'],
    );
  }

  String toJson() => json.encode(toMap());

  factory VipCard.fromJson(String source) =>
      VipCard.fromMap(json.decode(source));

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
