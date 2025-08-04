/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 19:31:14
 * @LastEditTime: 2025-03-08 09:03:38
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/views/player/controllers/common_video_play_controller.dart
 */

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:tik_tok_app/utils/logger.dart';

class CommonVideoPlayerController extends GetxController {
  bool playerInitialized = false;
  VideoController? playerVC;
  Player? player;

  ///播放结束
  StreamSubscription<bool>? _endSubs;
  StreamSubscription<Duration>? _postionSubs;

  bool _firstSeeked = false;
  //初始化播放器
  void _initAction() {
    String playPath = Get.arguments;
    assert(playPath.isNotEmpty, 'init player failed,play URL empty!');
    logger.d('播放地址>>>>:$playPath');
    final config = PlayerConfiguration(
      muted: false,
      title: '',
      osc: true,
      ready: () {
        playerInitialized = true;
        update();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(
      player!,
      configuration: VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );

    _endSubs = player!.stream.completed.listen(_listenEnd);
    _postionSubs = player!.stream.position.listen(_listenPostion);
    player?.open(Media(playPath));
  }

  void _listenPostion(Duration duration) async {
    if (!kIsWeb) {
      if (!_firstSeeked && duration.inMilliseconds > 100) {
        _firstSeeked = true;
        await player!.seek(Duration.zero).then((_) {
          player!.play();
        });
      }
    }
  }

  void _listenEnd(bool complete) {
    if (complete) {
      player!.seek(Duration.zero).then((_) {
        player!.play();
      });
    }
  }

  @override
  void onClose() {
    _endSubs?.cancel();
    _postionSubs?.cancel();
    player?.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    _initAction();
  }
}
