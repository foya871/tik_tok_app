import 'dart:convert';

class UserSignInModel {
  final int? signCount;
  final int? integral;
  final int? nextIntegral;
  final bool? todaySignIn;

  UserSignInModel({
    this.signCount,
    this.integral,
    this.nextIntegral,
    this.todaySignIn,
  });

  UserSignInModel copyWith({
    int? signCount,
    int? integral,
    int? nextIntegral,
    bool? todaySignIn,
  }) {
    return UserSignInModel(
      signCount: signCount ?? this.signCount,
      integral: integral ?? this.integral,
      nextIntegral: nextIntegral ?? this.nextIntegral,
      todaySignIn: todaySignIn ?? this.todaySignIn,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signCount': signCount,
      'integral': integral,
      'nextIntegral': nextIntegral,
      'todaySignIn': todaySignIn,
    };
  }

  factory UserSignInModel.fromMap(Map<String, dynamic> map) {
    return UserSignInModel(
      signCount: map['signCount']?.toInt(),
      integral: map['integral']?.toInt(),
      nextIntegral: map['nextIntegral']?.toInt(),
      todaySignIn: map['todaySignIn'] as bool?,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserSignInModel.fromJson(String source) =>
      UserSignInModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserSignInModel(signCount: $signCount, integral: $integral, nextIntegral: $nextIntegral, todaySignIn: $todaySignIn)';
  }

  @override
  bool operator ==(covariant UserSignInModel other) {
    if (identical(this, other)) return true;

    return other.signCount == signCount &&
        other.integral == integral &&
        other.nextIntegral == nextIntegral &&
        other.todaySignIn == todaySignIn;
  }

  @override
  int get hashCode {
    return signCount.hashCode ^
        integral.hashCode ^
        nextIntegral.hashCode ^
        todaySignIn.hashCode;
  }
}
