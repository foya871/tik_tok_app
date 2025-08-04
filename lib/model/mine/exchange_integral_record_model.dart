import 'dart:convert';

class ExchangeIntegralRecordModel {
  final String? id;
  final int? userId;
  final int? prizeId;
  final int? integral;
  final int? sendNum;
  final String? desc;
  final int? type;
  final int? sendStatus;
  final String? createdAt;
  final String? updatedAt;

  ExchangeIntegralRecordModel({
    this.id,
    this.userId,
    this.prizeId,
    this.integral,
    this.sendNum,
    this.desc,
    this.type,
    this.sendStatus,
    this.createdAt,
    this.updatedAt,
  });

  ExchangeIntegralRecordModel copyWith({
    String? id,
    int? userId,
    int? prizeId,
    int? integral,
    int? sendNum,
    String? desc,
    int? type,
    int? sendStatus,
    String? createdAt,
    String? updatedAt,
  }) {
    return ExchangeIntegralRecordModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      prizeId: prizeId ?? this.prizeId,
      integral: integral ?? this.integral,
      sendNum: sendNum ?? this.sendNum,
      desc: desc ?? this.desc,
      type: type ?? this.type,
      sendStatus: sendStatus ?? this.sendStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'prizeId': prizeId,
      'integral': integral,
      'sendNum': sendNum,
      'desc': desc,
      'type': type,
      'sendStatus': sendStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory ExchangeIntegralRecordModel.fromMap(Map<String, dynamic> map) {
    return ExchangeIntegralRecordModel(
      id: map['id'] as String?,
      userId: map['userId']?.toInt() as int?,
      prizeId: map['prizeId']?.toInt() as int?,
      integral: map['integral']?.toInt() as int?,
      sendNum: map['sendNum']?.toInt() as int?,
      desc: map['desc'] as String?,
      type: map['type']?.toInt() as int?,
      sendStatus: map['sendStatus'] as int?,
      createdAt: map['createdAt'] as String?,
      updatedAt: map['updatedAt'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory ExchangeIntegralRecordModel.fromJson(String source) =>
      ExchangeIntegralRecordModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ExchangeIntegralRecordModel(id: $id, userId: $userId, prizeId: $prizeId, integral: $integral, sendNum: $sendNum, desc: $desc, type: $type, sendStatus: $sendStatus, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant ExchangeIntegralRecordModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.userId == userId &&
        other.prizeId == prizeId &&
        other.integral == integral &&
        other.sendNum == sendNum &&
        other.desc == desc &&
        other.type == type &&
        other.sendStatus == sendStatus &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        prizeId.hashCode ^
        integral.hashCode ^
        sendNum.hashCode ^
        desc.hashCode ^
        type.hashCode ^
        sendStatus.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
