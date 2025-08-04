/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-07 22:19:06
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-07 22:21:05
 * @FilePath: /tik_tok_app/lib/model/mine/integral_prizes_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:convert';

class IntegralPrizesModel {
  final int? prizeId;
  final String? prizeName;
  final int? prizeType;
  final int? needIntegral;
  final int? sendNum;

  IntegralPrizesModel({
    this.prizeId,
    this.prizeName,
    this.prizeType,
    this.needIntegral,
    this.sendNum,
  });

  IntegralPrizesModel copyWith({
    int? prizeId,
    String? prizeName,
    int? prizeType,
    int? needIntegral,
    int? sendNum,
  }) {
    return IntegralPrizesModel(
      prizeId: prizeId ?? this.prizeId,
      prizeName: prizeName ?? this.prizeName,
      prizeType: prizeType ?? this.prizeType,
      needIntegral: needIntegral ?? this.needIntegral,
      sendNum: sendNum ?? this.sendNum,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prizeId': prizeId,
      'prizeName': prizeName,
      'prizeType': prizeType,
      'needIntegral': needIntegral,
      'sendNum': sendNum,
    };
  }

  factory IntegralPrizesModel.fromMap(Map<String, dynamic> map) {
    return IntegralPrizesModel(
      prizeId: map['prizeId'] as int?,
      prizeName: map['prizeName'] as String?,
      prizeType: map['prizeType'] as int?,
      needIntegral: map['needIntegral'] as int?,
      sendNum: map['sendNum'] as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory IntegralPrizesModel.fromJson(String source) =>
      IntegralPrizesModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'IntegralPrizesModel(prizeId: $prizeId, prizeName: $prizeName, prizeType: $prizeType, needIntegral: $needIntegral, sendNum: $sendNum)';
  }

  @override
  bool operator ==(covariant IntegralPrizesModel other) {
    if (identical(this, other)) return true;

    return other.prizeId == prizeId &&
        other.prizeName == prizeName &&
        other.prizeType == prizeType &&
        other.needIntegral == needIntegral &&
        other.sendNum == sendNum;
  }

  @override
  int get hashCode {
    return prizeId.hashCode ^
        prizeName.hashCode ^
        prizeType.hashCode ^
        needIntegral.hashCode ^
        sendNum.hashCode;
  }
}
