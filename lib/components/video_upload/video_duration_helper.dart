import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import 'platform_video_utils_mobile.dart'
    if (dart.library.html) 'platform_video_utils_web.dart';

class VideoDurationHelper {
  static final _cache = <String, double>{};

  /// 获取视频时长，单位：秒（double）
  static Future<double> getVideoDuration(Uint8List bytes) async {
    try {
      final key = _generateKey(bytes);

      if (_cache.containsKey(key)) {
        return _cache[key]!;
      }

      final duration = await getPlatformVideoDuration(bytes);
      _cache[key] = duration;
      return duration;
    } catch (e) {
      return 10;
    }
  }

  /// 生成简单缓存 key
  static String _generateKey(Uint8List bytes) {
    // 你可以改成更严谨的 hash，比如 md5(bytes)，这里为了快用长度
    return bytes.length.toString();
  }
}
