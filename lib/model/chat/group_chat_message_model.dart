import 'dart:convert';

import 'package:get/get.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/utils.dart';

enum MessageSendingStatus {
  sending, // 发送中
  sent, // 已发送
  failed // 发送失败
}

class GroupChatMessageModel {
  final bool? administrators;
  final int? awardNum;
  final int? cardId;
  final String? cardName;
  final int? communityLevel;
  final String? content;
  final String? createdAt;
  final int? expiredTime;
  final bool? groupLeader;
  final String? identityMark;
  final List<String>? imgs;
  final int? msgId;
  final int? msgType;
  final bool? officialUser;
  final Quote? quote;
  final String? recordAt;
  final String? redEnvelopeEndAt;
  final int? redEnvelopeNum;
  final int? redEnvelopeType;
  final int? roomId;
  final String? sendLogo;
  final String? sendNickName;
  final int? sendUserId;
  final String? topColour;
  final bool? topMessage;
  final int? vipType;
  final MessageSendingStatus? sendingStatus;

  GroupChatMessageModel({
    this.administrators,
    this.awardNum,
    this.cardId,
    this.cardName,
    this.communityLevel,
    this.content,
    this.createdAt,
    this.expiredTime,
    this.groupLeader,
    this.identityMark,
    this.imgs,
    this.msgId,
    this.msgType,
    this.officialUser,
    this.quote,
    this.recordAt,
    this.redEnvelopeEndAt,
    this.redEnvelopeNum,
    this.redEnvelopeType,
    this.roomId,
    this.sendLogo,
    this.sendNickName,
    this.sendUserId,
    this.topColour,
    this.topMessage,
    this.vipType,
    this.sendingStatus,
  });

  GroupChatMessageModel copyWith({
    bool? administrators,
    int? awardNum,
    int? cardId,
    String? cardName,
    int? communityLevel,
    String? content,
    String? createdAt,
    int? expiredTime,
    bool? groupLeader,
    String? identityMark,
    List<String>? imgs,
    int? msgId,
    int? msgType,
    bool? officialUser,
    Quote? quote,
    String? recordAt,
    String? redEnvelopeEndAt,
    int? redEnvelopeNum,
    int? redEnvelopeType,
    int? roomId,
    String? sendLogo,
    String? sendNickName,
    int? sendUserId,
    String? topColour,
    bool? topMessage,
    int? vipType,
    MessageSendingStatus? sendingStatus,
  }) {
    return GroupChatMessageModel(
      administrators: administrators ?? this.administrators,
      awardNum: awardNum ?? this.awardNum,
      cardId: cardId ?? this.cardId,
      cardName: cardName ?? this.cardName,
      communityLevel: communityLevel ?? this.communityLevel,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      expiredTime: expiredTime ?? this.expiredTime,
      groupLeader: groupLeader ?? this.groupLeader,
      identityMark: identityMark ?? this.identityMark,
      imgs: imgs ?? this.imgs,
      msgId: msgId ?? this.msgId,
      msgType: msgType ?? this.msgType,
      officialUser: officialUser ?? this.officialUser,
      quote: quote ?? this.quote,
      recordAt: recordAt ?? this.recordAt,
      redEnvelopeEndAt: redEnvelopeEndAt ?? this.redEnvelopeEndAt,
      redEnvelopeNum: redEnvelopeNum ?? this.redEnvelopeNum,
      redEnvelopeType: redEnvelopeType ?? this.redEnvelopeType,
      roomId: roomId ?? this.roomId,
      sendLogo: sendLogo ?? this.sendLogo,
      sendNickName: sendNickName ?? this.sendNickName,
      sendUserId: sendUserId ?? this.sendUserId,
      topColour: topColour ?? this.topColour,
      topMessage: topMessage ?? this.topMessage,
      vipType: vipType ?? this.vipType,
      sendingStatus: sendingStatus ?? this.sendingStatus,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'administrators': administrators,
      'awardNum': awardNum,
      'cardId': cardId,
      'cardName': cardName,
      'communityLevel': communityLevel,
      'content': content,
      'createdAt': createdAt,
      'expiredTime': expiredTime,
      'groupLeader': groupLeader,
      'identityMark': identityMark,
      'imgs': imgs,
      'msgId': msgId,
      'msgType': msgType,
      'officialUser': officialUser,
      'quote': quote?.toMap(),
      'recordAt': recordAt,
      'redEnvelopeEndAt': redEnvelopeEndAt,
      'redEnvelopeNum': redEnvelopeNum,
      'redEnvelopeType': redEnvelopeType,
      'roomId': roomId,
      'sendLogo': sendLogo,
      'sendNickName': sendNickName,
      'sendUserId': sendUserId,
      'topColour': topColour,
      'topMessage': topMessage,
      'vipType': vipType,
    };
  }

  factory GroupChatMessageModel.fromMap(Map<String, dynamic> map) {
    return GroupChatMessageModel(
      administrators: map['administrators'],
      awardNum: map['awardNum'],
      cardId: map['cardId'],
      cardName: map['cardName'],
      communityLevel: map['communityLevel'],
      content: map['content'],
      createdAt: map['createdAt'],
      expiredTime: map['expiredTime'],
      groupLeader: map['groupLeader'],
      identityMark: map['identityMark'],
      imgs: map['imgs'] != null ? List<String>.from(map['imgs']) : null,
      msgId: map['msgId'],
      msgType: map['msgType'],
      officialUser: map['officialUser'],
      quote: map['quote'] != null ? Quote.fromMap(map['quote']) : null,
      recordAt: map['recordAt'],
      redEnvelopeEndAt: map['redEnvelopeEndAt'],
      redEnvelopeNum: map['redEnvelopeNum'],
      redEnvelopeType: map['redEnvelopeType'],
      roomId: map['roomId'],
      sendLogo: map['sendLogo'],
      sendNickName: map['sendNickName'],
      sendUserId: map['sendUserId'],
      topColour: map['topColour'],
      topMessage: map['topMessage'],
      vipType: map['vipType'],
    );
  }

  String toJson() => json.encode(toMap());

  factory GroupChatMessageModel.fromJson(String source) =>
      GroupChatMessageModel.fromMap(json.decode(source));
}

class Quote {
  final int? awardNum;
  final String? content;
  final List<String>? imgs;
  final int? msgId;
  final int? msgType;
  final String? redEnvelopeEndAt;
  final int? redEnvelopeNum;
  final int? redEnvelopeType;
  final String? sendNickName;
  final int? sendUserId;
  final VipCard? vipCard;

  Quote({
    this.awardNum,
    this.content,
    this.imgs,
    this.msgId,
    this.msgType,
    this.redEnvelopeEndAt,
    this.redEnvelopeNum,
    this.redEnvelopeType,
    this.sendNickName,
    this.sendUserId,
    this.vipCard,
  });

  Quote copyWith({
    int? awardNum,
    String? content,
    List<String>? imgs,
    int? msgId,
    int? msgType,
    String? redEnvelopeEndAt,
    int? redEnvelopeNum,
    int? redEnvelopeType,
    String? sendNickName,
    int? sendUserId,
    VipCard? vipCard,
  }) {
    return Quote(
      awardNum: awardNum ?? this.awardNum,
      content: content ?? this.content,
      imgs: imgs ?? this.imgs,
      msgId: msgId ?? this.msgId,
      msgType: msgType ?? this.msgType,
      redEnvelopeEndAt: redEnvelopeEndAt ?? this.redEnvelopeEndAt,
      redEnvelopeNum: redEnvelopeNum ?? this.redEnvelopeNum,
      redEnvelopeType: redEnvelopeType ?? this.redEnvelopeType,
      sendNickName: sendNickName ?? this.sendNickName,
      sendUserId: sendUserId ?? this.sendUserId,
      vipCard: vipCard ?? this.vipCard,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'awardNum': awardNum,
      'content': content,
      'imgs': imgs,
      'msgId': msgId,
      'msgType': msgType,
      'redEnvelopeEndAt': redEnvelopeEndAt,
      'redEnvelopeNum': redEnvelopeNum,
      'redEnvelopeType': redEnvelopeType,
      'sendNickName': sendNickName,
      'sendUserId': sendUserId,
      'vipCard': vipCard?.toMap(),
    };
  }

  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote(
      awardNum: map['awardNum'],
      content: map['content'],
      imgs: map['imgs'] != null ? List<String>.from(map['imgs']) : null,
      msgId: map['msgId'],
      msgType: map['msgType'],
      redEnvelopeEndAt: map['redEnvelopeEndAt'],
      redEnvelopeNum: map['redEnvelopeNum'],
      redEnvelopeType: map['redEnvelopeType'],
      sendNickName: map['sendNickName'],
      sendUserId: map['sendUserId'],
      vipCard: map['vipCard'] != null ? VipCard.fromMap(map['vipCard']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Quote.fromJson(String source) => Quote.fromMap(json.decode(source));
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
      cardId: map['cardId'],
      cardName: map['cardName'],
    );
  }

  String toJson() => json.encode(toMap());

  factory VipCard.fromJson(String source) =>
      VipCard.fromMap(json.decode(source));
}

extension MessageList on GroupChatMessageModel {
  bool get isMe {
    final UserService userService = Get.find();
    if (userService.user.userId == null) {
      return false;
    } else {
      return userService.user.userId == sendUserId;
    }
  }

  String get formatedTime {
    return Utils.dateFmt(
      createdAt ?? "",
      ["HH", ".", "nn"],
    );
  }
}

extension ChatMessageListExtensions on List<GroupChatMessageModel> {
  Map<String, List<GroupChatMessageModel>> groupByDate() {
    return groupMessagesByDate(
      this,
    );
  }

  // 主要转换函数
  Map<String, List<GroupChatMessageModel>> groupMessagesByDate(
      List<GroupChatMessageModel> messages) {
    final Map<String, List<GroupChatMessageModel>> result = {};

    for (final message in messages) {
      final createdAt = message.createdAt;
      if (createdAt == null || createdAt.isEmpty) {
        // 处理空或无效的createdAt
        _addToUnknown(result, message);
        continue;
      }

      try {
        final formattedDate = Utils.dateFmt(createdAt, ["mm", "月", "dd", "日"]);
        // 分组存储
        result.putIfAbsent(formattedDate, () => []).add(message);
      } catch (e) {
        // 日期解析失败处理
        _addToUnknown(result, message);
      }
    }

    return result;
  }

// 处理无效日期条目
  void _addToUnknown(
      Map<String, List<GroupChatMessageModel>> map, GroupChatMessageModel msg) {
    const unknownKey = '未知日期';
    map.putIfAbsent(unknownKey, () => []).add(msg);
  }
}
