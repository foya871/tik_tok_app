/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-24 20:48:34
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-24 21:57:01
 * @FilePath: /tik_tok_app/lib/model/featured/hot_blogger_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:convert';

class BloggerModel {
  bool attention = false;
  final int? bu;
  final String? logo;
  final String? nickName;
  final int? userId;
  final int? workNum;

  void onToggleAttentionSuccess() => attention = !attention;

  BloggerModel({
    required this.attention,
    this.bu,
    this.logo,
    this.nickName,
    this.userId,
    this.workNum,
  });

  BloggerModel copyWith({
    required bool attention,
    int? bu,
    String? logo,
    String? nickName,
    int? userId,
    int? workNum,
  }) {
    return BloggerModel(
      attention: attention,
      bu: bu ?? this.bu,
      logo: logo ?? this.logo,
      nickName: nickName ?? this.nickName,
      userId: userId ?? this.userId,
      workNum: workNum ?? this.workNum,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attention': attention,
      'bu': bu,
      'logo': logo,
      'nickName': nickName,
      'userId': userId,
      'workNum': workNum,
    };
  }

  factory BloggerModel.fromMap(Map<String, dynamic> map) {
    return BloggerModel(
      attention: (map['attention'] ?? false) as bool,
      bu: map['bu'] != null ? map['bu'] as int : null,
      logo: map['logo'] as String?,
      nickName: map['nickName'] as String?,
      userId: map['userId'] != null ? map['userId'] as int : null,
      workNum: map['workNum'] != null ? map['workNum'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory BloggerModel.fromJson(String source) =>
      BloggerModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'HotBloggerModel(attention: $attention, bu: $bu, logo: $logo, nickName: $nickName, userId: $userId, workNum: $workNum)';
  }

  @override
  bool operator ==(covariant BloggerModel other) {
    if (identical(this, other)) return true;

    return other.attention == attention &&
        other.bu == bu &&
        other.logo == logo &&
        other.nickName == nickName &&
        other.userId == userId &&
        other.workNum == workNum;
  }

  @override
  int get hashCode {
    return attention.hashCode ^
        bu.hashCode ^
        logo.hashCode ^
        nickName.hashCode ^
        userId.hashCode ^
        workNum.hashCode;
  }
}
