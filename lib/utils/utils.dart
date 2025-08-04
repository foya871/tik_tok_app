import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:tik_tok_app/utils/logger.dart';

import 'extension.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

abstract class Utils {
  static final _random = Random();

  static String secondsToTime(int? duration,
      {String defaultValue = '', bool short = true}) {
    if (duration == null || duration <= 0) return defaultValue;

    final dInt = duration.floor();
    final h = dInt ~/ 3600;
    final m = (dInt - (h * 3600)) ~/ 60;
    final s = dInt % 60;
    List<int> arr = [h, m, s];
    if (short) {
      arr = arr.trimLeading((e) => e == 0);
    }

    return arr.map((e) => '$e'.padLeft(2, '0')).join(':');
  }

  // 01:01 => 00:00
  // 01:01:01 => 00:00:00
  static String secondsToZeroTime(int? duration,
          {String defaultValue = '', bool short = true}) =>
      secondsToTime(duration, defaultValue: defaultValue, short: short)
          .replaceAllMapped(RegExp(r'[1-9]'), (match) => '0');

  static List<Widget> widgetsJoinSeperator(
    List<Widget> widgets,
    Widget sep, {
    bool head = false,
    bool tail = false,
  }) {
    List<Widget> result = [];
    if (widgets.isNotEmpty) {
      if (head) result.add(sep);
      for (var i = 0; i < widgets.length - 1; i++) {
        result.add(widgets[i]);
        result.add(sep);
      }
      result.add(widgets[widgets.length - 1]);
      if (tail) {
        result.add(sep);
      }
    }
    return result;
  }

  /// k w化处理
  static String numFmt(int number, {bool upper = false}) {
    var shortForm = "";
    final k = upper ? 'K' : 'k';
    final w = upper ? 'W' : 'w';
    if (number < 1000) {
      shortForm = number.toString();
    } else if (number >= 1000 && number < 10000) {
      shortForm = "${(number / 1000).toStringAsFixed(1)}$k";
    } else {
      shortForm = "${(number / 10000).toStringAsFixed(1)}$w";
    }
    return shortForm;
  }

  static String numFmtCh(int number) {
    var shortForm = '';
    if (number < 10000) {
      shortForm = number.toString();
    } else {
      shortForm = '${(number / 10000).toStringAsFixed(1)}万';
    }
    return shortForm;
  }

  //日期格式化
  static String dateFmt(
    String v, [
    List<String> formats = const ['yyyy', '.', 'mm', '.', 'dd'],
    bool toCST = true,
  ]) {
    var result = '';
    const cstOffset = Duration(hours: 8);

    try {
      DateTime date = v.isEmpty ? DateTime.now() : DateTime.parse(v);
      if (toCST && date.timeZoneOffset.compareTo(cstOffset) != 0) {
        // 这里add之后仍然是utc时间
        // !! 如果使用 z Z 时区相关format会有问题
        date = date.toUtc().add(cstOffset);
      }

      result = formatDate(date, formats);
    } on Exception catch (e) {
      logger.d("dateFmt pasrse error:$e");
    }
    return result;
  }

  // 1分钟前, 1小时前,1天前,1个月前,1年前
  static String dateAgo(String v) {
    const hoursPerDay = 24;
    const daysPerMonth = 30;
    const hoursPerMonth = 24 * daysPerMonth;
    const daysPerYear = 365;
    const monthsPerYear = 12;
    const hoursPerYear = hoursPerMonth * monthsPerYear;
    final date = DateTime.tryParse(v);
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff < const Duration(minutes: 1)) {
      return '刚刚';
    } else if (diff < const Duration(hours: 1)) {
      return '${diff.inMinutes}分钟前';
    } else if (diff < const Duration(days: 1)) {
      return '${diff.inHours}小时前';
    } else if (diff < const Duration(days: daysPerMonth)) {
      return '${diff.inHours ~/ hoursPerDay}天前';
    } else if (diff < const Duration(days: daysPerYear)) {
      return '${diff.inHours ~/ hoursPerMonth}个月前';
    } else {
      return '${diff.inHours ~/ hoursPerYear}年前';
    }
  }

  static String formatTime(String timeString) {
    if (timeString == "") {
      return "";
    }
    // 解析时间字符串为 DateTime 对象
    DateTime inputDateTime = DateTime.parse(timeString);

    // 获取当前时间
    DateTime now = DateTime.now();

    // 获取今天的起始时间（00:00:00）
    DateTime startOfDay = DateTime(now.year, now.month, now.day);

    // 获取昨天的日期
    DateTime yesterday = startOfDay.subtract(const Duration(days: 1));

    // 获取前天的日期
    DateTime dayBeforeYesterday = startOfDay.subtract(const Duration(days: 2));

    // 判断时间与当前日期的关系
    if (inputDateTime.isAfter(startOfDay)) {
      // 如果是今天，显示时间（HH:mm:ss）
      return inputDateTime.toString().substring(11, 19); // 提取 HH:mm:ss 部分
    } else if (inputDateTime.isAfter(yesterday) &&
        inputDateTime.isBefore(startOfDay)) {
      // 如果是昨天
      return "昨天";
    } else if (inputDateTime.isAfter(dayBeforeYesterday) &&
        inputDateTime.isBefore(yesterday)) {
      // 如果是前天
      return "前天";
    } else {
      // 如果是更早的日期，显示完整日期（yyyy-MM-dd）
      return inputDateTime.toString().substring(0, 10); // 提取 yyyy-MM-dd 部分
    }
  }

  static TextPainter _textPainter(
    String text, {
    required double maxWidth,
    TextStyle? style,
    TextDirection textDirection = TextDirection.ltr,
  }) {
    final span = TextSpan(text: text, style: style);
    final painter = TextPainter(text: span, textDirection: textDirection);
    painter.layout(maxWidth: maxWidth);
    return painter;
  }

  static Size sizeOfText(String text,
      {required double maxWidth, TextStyle? style}) {
    final painter = _textPainter(text, maxWidth: maxWidth);
    return Size(painter.width, painter.height);
  }

  ///计算问题高度
  static double heigthOfText(String text, double fontSize,
      FontWeight fontWeight, double maxWidth, int maxLines) {
    TextPainter textPainter = TextPainter(
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontWeight: fontWeight, //字重
          fontSize: fontSize, //字体大小
        ),
      ),
    );
    //最大宽度
    textPainter.layout(maxWidth: maxWidth);
    //返回高度
    return textPainter.height;
  }

  // 行数
  static int linesOfText(String text,
      {required double maxWidth, TextStyle? style}) {
    final painter = _textPainter(text, maxWidth: maxWidth);
    return painter.computeLineMetrics().length;
  }

  ///计算文本宽度
  static calculateTextWidth(String text, TextStyle style, double maxWidth) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
    return textPainter.size.width;
  }

  static String md5Bytes(Uint8List bytes) => md5.convert(bytes).toString();

  static String md5String(String s) => md5.convert(utf8.encode(s)).toString();

  // [0, max)
  static int randInt(int max) => _random.nextInt(max);

  static T? asType<T>(dynamic value, {T? defaultValue}) {
    if (value == null) return null;
    return value is T ? value : defaultValue;
  }

  static List<String> get alphabetUpper =>
      List.generate(26, (i) => String.fromCharCode(i + 65));

  ///根据秒计算时长
  static String convertSeconds(int totalSeconds) {
    int hours = totalSeconds ~/ 3600; // 计算小时
    int minutes = (totalSeconds % 3600) ~/ 60; // 计算分钟
    int seconds = totalSeconds % 60; // 计算秒数

    // 格式化分钟和秒数，确保为两位数
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = seconds.toString().padLeft(2, '0');

    // 根据小时是否为 0 来构建结果字符串
    if (hours > 0) {
      return '$hours:$formattedMinutes:$formattedSeconds';
    } else {
      return '$formattedMinutes:$formattedSeconds';
    }
  }

  static String convertSecondsToDayHourMinuteSecond(int totalSeconds) {
    // 计算天数
    int days = totalSeconds ~/ 86400;
    // 扣除天数后的剩余秒数
    int remainingAfterDays = totalSeconds % 86400;
    // 计算小时（剩余秒数中有多少小时）
    int hours = remainingAfterDays ~/ 3600;
    // 扣除小时后的剩余秒数
    int remainingAfterHours = remainingAfterDays % 3600;
    // 计算分钟和秒数
    int minutes = remainingAfterHours ~/ 60;
    int seconds = remainingAfterHours % 60;

    // 格式化小时、分钟、秒为两位数字
    String formattedHours = hours.toString().padLeft(2, '0');
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = seconds.toString().padLeft(2, '0');

    // 根据天数和小时是否为 0 构造字符串
    if (days > 0) {
      return '$days天 $formattedHours:$formattedMinutes:$formattedSeconds';
    } else if (hours > 0) {
      return '$formattedHours:$formattedMinutes:$formattedSeconds';
    } else {
      return '$formattedMinutes:$formattedSeconds';
    }
  }

  //日期格式化，带横杠链接
  static String dateFmtWith(
    String v, [
    List<String> formats = const ['yyyy', '-', 'mm', '-', 'dd'],
    bool toCST = true,
  ]) {
    var result = '';
    const cstOffset = Duration(hours: 8);

    try {
      DateTime date = v.isEmpty ? DateTime.now() : DateTime.parse(v);
      if (toCST && date.timeZoneOffset.compareTo(cstOffset) != 0) {
        // 这里add之后仍然是utc时间
        // !! 如果使用 z Z 时区相关format会有问题
        date = date.toUtc().add(cstOffset);
      }

      result = formatDate(date, formats);
    } on Exception catch (e) {
      logger.d("dateFmt pasrse error:$e");
    }
    return result;
  }

  static String generateVideoPlayControllerTag(int videoId) {
    return "videoPlayController_$videoId";
  }

  static String generatePlayerControllerTag(int videoId) {
    return "playerController_$videoId";
  }

  static String generateVideoCommentControllerTag(int videoId) {
    return "videoCommentController_$videoId";
  }

  static String formatDuration(int milliseconds, {bool isShowUnit = false}) {
    // 每单位时间的毫秒数
    const int dayInMillis = 86400000; // 1天 = 24 * 60 * 60 * 1000
    const int hourInMillis = 3600000; // 1小时 = 60 * 60 * 1000
    const int minuteInMillis = 60000; // 1分钟 = 60 * 1000
    const int secondInMillis = 1000; // 1秒 = 1000毫秒

    // 计算天数、小时、分钟、秒
    int days = milliseconds ~/ dayInMillis;
    milliseconds %= dayInMillis;
    int hours = milliseconds ~/ hourInMillis;
    milliseconds %= hourInMillis;
    int minutes = milliseconds ~/ minuteInMillis;
    milliseconds %= minuteInMillis;
    int seconds = milliseconds ~/ secondInMillis;
// 格式化时间，确保分钟和秒是两位数
    String formatMinutes = minutes.toString().padLeft(2, '0');
    String formatSeconds = seconds.toString().padLeft(2, '0');
    // 构建返回的时间字符串
    if (isShowUnit) {
      if (days > 0) {
        return '$days 天 $hours 小时 $formatMinutes 分 $formatSeconds 秒';
      } else if (hours > 0) {
        return '$hours 小时 $formatMinutes 分 $formatSeconds 秒';
      } else if (minutes > 0) {
        return '$formatMinutes 分 $formatSeconds 秒';
      } else {
        return '$formatSeconds 秒';
      }
    } else {
      if (days > 0) {
        return '$days天 $hours:$formatMinutes:$formatSeconds';
      } else if (hours > 0) {
        return '$hours:$formatMinutes:$formatSeconds';
      } else if (minutes > 0) {
        return '$formatMinutes:$formatSeconds';
      } else {
        return formatSeconds;
      }
    }
  }

  static bool isEmpty(Object? object) {
    if (object == null) return true;
    if (object is String && object.isEmpty) {
      return true;
    } else if (object is Iterable && object.isEmpty) {
      return true;
    } else if (object is Map && object.isEmpty) {
      return true;
    }
    return false;
  }

  static Future<bool> checkNetworkStatus() async {
    try {
      final List<ConnectivityResult> connectivityResult =
          await (Connectivity().checkConnectivity());
      if (!connectivityResult.contains(ConnectivityResult.none)) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// 根据 value 参数生成唯一的字符串
  static String generateUniqueString(String value) {
    return md5String(value.toString());
  }
}

/// 数据判空 接受任意类型数据
bool isEmpty(Object? obj) => Utils.isEmpty(obj);

/// 数据判空 接受任意类型数据
bool notEmpty(Object? obj) => !Utils.isEmpty(obj);
