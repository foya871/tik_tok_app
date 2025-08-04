import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:tik_tok_app/env/environment_service.dart';

class PlayerController extends GetxController {
  /// 播放器
  Player? player;

  /// 视频控制器
  VideoController? playerController;

  /// 当前播放位置(进度)
  StreamSubscription<Duration>? _playerStreamSubscriptionPosition;

  /// 视频时长
  StreamSubscription<Duration>? _playerStreamSubscriptionDuration;

  /// 是否正在播放
  StreamSubscription<bool>? _playerStreamSubscriptionPlaying;

  /// 播放完成
  StreamSubscription<bool>? _playerStreamSubscriptionCompleted;

  /// 错误
  StreamSubscription<String>? _playerStreamSubscriptionError;

  /// 当前播放位置(进度)
  Duration playedPositionDuration = Duration.zero;

  /// 视频时长
  Duration videoDuration = Duration.zero;

  /// 是否正在播放
  bool? isPlaying;

  /// 是否暂停
  bool? isPaused;

  /// 是否播放完成
  bool? isCompleted;

  /// 是否错误
  bool? isError;

  /// 当前播放视频url
  String? _currentVideoUrl;

  /// 是否可以观看
  bool? _canWatch;

  /// 是否是第一次播放
  bool _isFirstPlay = true;

  /// 播放状态回调
  void Function(bool)? playerPlayStateCallback;

  /// 播放错误回调
  void Function(String)? playerPlayErrorCallback;

  /// 播放完成回调
  void Function(bool)? playerPlayCompletedCallback;

  /// 播放进度回调
  void Function(Duration)? playerPlayProgressCallback;

  /// 当前播放位置(进度)
  void _playerStreamSubscriptionListenerPosition(Duration position) {
    playedPositionDuration = position;
    playerPlayProgressCallback?.call(position);

    if (_isFirstPlay == true && position.inMilliseconds >= 500 && !kIsWeb) {
      _isFirstPlay = false;
      player!.seek(Duration.zero).then((value) {
        player!.play();
      });
      return;
    }

    if (position.inSeconds > Environment.canWatchIsFalseDuration.inSeconds &&
        _canWatch == false) {
      player!.pause();
      player!.seek(Duration.zero);
    }
    update();
  }

  /// 是否正在播放
  void _playerStreamSubscriptionListenerPlaying(bool playing) {
    isPlaying = playing;
    playerPlayStateCallback?.call(playing);

    update();
  }

  /// 视频时长
  void _playerStreamSubscriptionListenerDuration(Duration duration) {
    videoDuration = duration;

    update();
  }

  /// 播放完成
  void _playerStreamSubscriptionListenerCompleted(bool completed) {
    isCompleted = completed;
    playerPlayCompletedCallback?.call(completed);
    update();
  }

  void _playerStreamSubscriptionListenerError(String error) {
    isError = true;
    playerPlayErrorCallback?.call(error);
    update();
  }

  /// 准备就绪
  void _onPlayerReady() {
    if (player == null) return;

    ///当前进度信息
    _playerStreamSubscriptionPosition = player!.stream.position
        .listen(_playerStreamSubscriptionListenerPosition);

    ///是否正在播放
    _playerStreamSubscriptionPlaying =
        player!.stream.playing.listen(_playerStreamSubscriptionListenerPlaying);

    ///时长
    _playerStreamSubscriptionDuration = player!.stream.duration
        .listen(_playerStreamSubscriptionListenerDuration);

    ///播放完成
    _playerStreamSubscriptionCompleted = player!.stream.completed
        .listen(_playerStreamSubscriptionListenerCompleted);

    ///错误
    _playerStreamSubscriptionError =
        player!.stream.error.listen(_playerStreamSubscriptionListenerError);
  }

  void initPlayer() {
    player = Player(
        configuration: PlayerConfiguration(
            muted: false, title: '', osc: true, ready: _onPlayerReady));
    playerController = VideoController(
      player!,
      configuration: VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );

    update();
  }

  /// 打开视频
  Future<void> openVideo(String videoUrl, {bool play = true}) async {
    await player!.open(Media(videoUrl), play: play);
    _currentVideoUrl = videoUrl;
  }

  Future<void> changeVideo(String videoUrl) async {
    if (_currentVideoUrl == videoUrl) return;
    try {
      final wasPlaying = isPlaying;
      final currentPosition = playedPositionDuration;

      // 2. 暂停播放（不调用 stop()，避免状态重置）
      await player!.pause();

      // 3. 加载新源
      await player!.open(Media(videoUrl));

      // 4. 等待新源加载完成（监听 'ready' 事件更可靠）
      await player!.stream.buffering.firstWhere((buffering) => !buffering);

      // 5. 直接跳转到保存的进度（无需等待播放状态）
      await player!.seek(currentPosition);

      // 6. 恢复播放状态（如果之前正在播放）
      if (wasPlaying == true) {
        await player!.play();
      }
    } catch (e) {
      await player!.play();
    } finally {
      _currentVideoUrl = videoUrl;
      update();
    }
  }

  void setCanWatch({bool canWatch = false}) {
    _canWatch = canWatch;
  }

  void bindPlayerEvents({
    void Function(bool)? playStateCallback,
    void Function(String)? playErrorCallback,
    void Function(bool)? playCompletedCallback,
    void Function(Duration)? playProgressCallback,
  }) {
    playerPlayStateCallback = playStateCallback;
    playerPlayErrorCallback = playErrorCallback;
    playerPlayCompletedCallback = playCompletedCallback;
    playerPlayProgressCallback = playProgressCallback;
  }

  @override
  void onInit() {
    super.onInit();
    initPlayer();
  }

  @override
  void onClose() {
    _playerStreamSubscriptionPosition?.cancel();
    _playerStreamSubscriptionDuration?.cancel();
    _playerStreamSubscriptionPlaying?.cancel();
    _playerStreamSubscriptionCompleted?.cancel();
    _playerStreamSubscriptionError?.cancel();
    player?.dispose();
    super.onClose();
  }
}
