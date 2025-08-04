import 'dart:typed_data';
import 'dart:io' as io;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart';

Future<double> getPlatformVideoDuration(Uint8List bytes) async {
  final tempDir = await getTemporaryDirectory();
  final tempFile =
      io.File('${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.mp4');
  await tempFile.writeAsBytes(bytes);

  const channel = MethodChannel('platform_video_utils');

  try {
    final durationMs = await channel.invokeMethod<int>('getVideoDuration', {
      'path': tempFile.path,
    });

    try {
      await tempFile.delete();
    } catch (_) {}

    if (durationMs != null) {
      return (durationMs / 1000).toDouble();
    } else {
      throw Exception('无法获取视频时长');
    }
  } catch (e) {
    try {
      await tempFile.delete();
    } catch (_) {}
    rethrow;
  }
}
