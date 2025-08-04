class TimeUtils {
  /// 计算两个时间点之间的秒数差
  /// [startTime] 开始时间
  /// [endTime] 结束时间
  /// 返回秒数差
  static int calculateSecondsDifference(DateTime startTime, DateTime endTime) {
    return endTime.difference(startTime).inSeconds;
  }

  /// 计算两个时间点之间的秒数差（使用时间戳）
  /// [startTimestamp] 开始时间戳（毫秒）
  /// [endTimestamp] 结束时间戳（毫秒）
  /// 返回秒数差
  static int calculateSecondsDifferenceFromTimestamp(
      int startTimestamp, int endTimestamp) {
    return ((endTimestamp - startTimestamp) / 1000).round();
  }

  /// 暂停指定秒数
  /// [seconds] 要暂停的秒数
  static Future<void> sleep(int seconds) async {
    await Future.delayed(Duration(seconds: seconds));
  }
}
