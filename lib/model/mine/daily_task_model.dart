import 'dart:convert';

class DailyTaskModel {
  final int? missionId;
  final String? missionName;
  final int? integral;
  final int? missionType;
  final int? status;
  final bool? single;
  final int? numOfEveryDay;
  final int? finishedNum;

  DailyTaskModel({
    this.missionId,
    this.missionName,
    this.integral,
    this.missionType,
    this.status,
    this.single,
    this.numOfEveryDay,
    this.finishedNum,
  });

  DailyTaskModel copyWith({
    int? missionId,
    String? missionName,
    int? integral,
    int? missionType,
    int? status,
    bool? single,
    int? numOfEveryDay,
    int? finishedNum,
  }) {
    return DailyTaskModel(
      missionId: missionId ?? this.missionId,
      missionName: missionName ?? this.missionName,
      integral: integral ?? this.integral,
      missionType: missionType ?? this.missionType,
      status: status ?? this.status,
      single: single ?? this.single,
      numOfEveryDay: numOfEveryDay ?? this.numOfEveryDay,
      finishedNum: finishedNum ?? this.finishedNum,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'missionId': missionId,
      'missionName': missionName,
      'integral': integral,
      'missionType': missionType,
      'status': status,
      'single': single,
      'numOfEveryDay': numOfEveryDay,
      'finishedNum': finishedNum,
    };
  }

  factory DailyTaskModel.fromMap(Map<String, dynamic> map) {
    return DailyTaskModel(
      missionId: map['missionId'] as int?,
      missionName: map['missionName'] as String?,
      integral: map['integral'] as int?,
      missionType: map['missionType'] as int?,
      status: map['status'] as int?,
      single: map['single'] as bool?,
      numOfEveryDay: map['numOfEveryDay'] as int?,
      finishedNum: map['finishedNum'] as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory DailyTaskModel.fromJson(String source) =>
      DailyTaskModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'DailyTaskModel(missionId: $missionId, missionName: $missionName, integral: $integral, missionType: $missionType, status: $status, single: $single, numOfEveryDay: $numOfEveryDay, finishedNum: $finishedNum)';
  }

  @override
  bool operator ==(covariant DailyTaskModel other) {
    if (identical(this, other)) return true;

    return other.missionId == missionId &&
        other.missionName == missionName &&
        other.integral == integral &&
        other.missionType == missionType &&
        other.status == status &&
        other.single == single &&
        other.numOfEveryDay == numOfEveryDay &&
        other.finishedNum == finishedNum;
  }

  @override
  int get hashCode {
    return missionId.hashCode ^
        missionName.hashCode ^
        integral.hashCode ^
        missionType.hashCode ^
        status.hashCode ^
        single.hashCode ^
        numOfEveryDay.hashCode ^
        finishedNum.hashCode;
  }
}
