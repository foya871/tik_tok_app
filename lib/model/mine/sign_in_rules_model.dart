import 'dart:convert';

class SignInRuleModel {
  final int? signInCount;
  final int? integral;

  SignInRuleModel({
    this.signInCount,
    this.integral,
  });

  SignInRuleModel copyWith({
    int? signInCount,
    int? integral,
  }) {
    return SignInRuleModel(
      signInCount: signInCount ?? this.signInCount,
      integral: integral ?? this.integral,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signInCount': signInCount,
      'integral': integral,
    };
  }

  factory SignInRuleModel.fromMap(Map<String, dynamic> map) {
    return SignInRuleModel(
      signInCount: map['signInCount']?.toInt() as int?,
      integral: map['integral']?.toInt() as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory SignInRuleModel.fromJson(String source) =>
      SignInRuleModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'SignInRuleModel(signInCount: $signInCount, integral: $integral)';

  @override
  bool operator ==(covariant SignInRuleModel other) {
    if (identical(this, other)) return true;

    return other.signInCount == signInCount && other.integral == integral;
  }

  @override
  int get hashCode => signInCount.hashCode ^ integral.hashCode;
}
