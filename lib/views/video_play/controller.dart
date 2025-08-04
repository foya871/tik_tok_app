import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/announcement/announcement.dart';
import 'package:tik_tok_app/env/environment_service.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/play/cdn_model.dart';
import 'package:tik_tok_app/model/play_video_detail_model/play_video_detail_model.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:tik_tok_app/utils/time_utils.dart';

import 'package:tik_tok_app/utils/utils.dart';

import 'player/player_controller.dart';

class VideoPlayByVideoIdController extends GetxController {
  VideoPlayByVideoIdController({required this.videoId})
      : changeLineDialogTag = "changeLineDialogTag$videoId",
        playerControllerTag = Utils.generatePlayerControllerTag(videoId),
        _playerController =
            Get.find(tag: Utils.generatePlayerControllerTag(videoId)),
        _initTime = DateTime.now().millisecondsSinceEpoch;

  final List<String> tabs = ["视频", "评论"];

  final int videoId;

  final String playerControllerTag;

  late final int _initTime;

  final _userService = Get.find<UserService>();

  late final PlayerController _playerController;

  final authKey = ''.obs;

  final videoUrl = ''.obs;

  final cdnId = ''.obs;

  String changeLineDialogTag = '';

  final pausedAd = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);

  String get videoPlayFullUrl {
    if (authKey.value.isEmpty ||
        videoUrl.value.isEmpty ||
        cdnId.value.isEmpty) {
      return '';
    }

    return Environment.buildAuthPlayUrlString(
      videoUrl: videoUrl.value,
      authKey: authKey.value,
      id: cdnId.value,
    );
  }

  PlayVideoDetailModel? videoDetail;

  CdnRsp? currentLine;

  List<CdnRsp> lines = [];

  bool tryWatchEnd = false;

  bool canWatch = false;

  Duration playedPositionDuration = Duration.zero;

  bool isRenderPauseAd = false;

  void updateIsRenderPauseAd() {
    isRenderPauseAd = !isRenderPauseAd;
    update();
  }

  bool _startWatchAddStatisticsTimes = false;
  bool _playEndAddStatisticsTimes = false;

  // video/addStatisticsTimes
  void _addStatisticsTimes(bool isCompleted) {
    int millisecondsSinceEpoch = DateTime.now().millisecondsSinceEpoch;

    httpInstance.post(url: "video/addStatisticsTimes", body: {
      "videoId": videoId,
      "complete": isCompleted,
      "duration": TimeUtils.calculateSecondsDifferenceFromTimestamp(
          _initTime, millisecondsSinceEpoch),
      "progress": playedPositionDuration.inSeconds,
    });
  }

  void _playerPlayProgressCallback(Duration position) {
    playedPositionDuration = position;
    if (position.inSeconds >= Environment.canWatchIsFalseDuration.inSeconds &&
        canWatch == false) {
      updateTryWatchEnd(true);
    }

    if (position.inSeconds > 10 && _startWatchAddStatisticsTimes == false) {
      _startWatchAddStatisticsTimes = true;
      _addStatisticsTimes(false);
    }
  }

  void _playerPlayStateCallback(bool isPlaying) {
    if (isPlaying == false && playedPositionDuration.inSeconds > 1) {
      updateIsRenderPauseAd();
      update();
    }
  }

  void _playerPlayCompletedCallback(bool isCompleted) {
    if (isCompleted && _playEndAddStatisticsTimes == false) {
      _playEndAddStatisticsTimes = true;
      _addStatisticsTimes(isCompleted);
    }
  }

  void updateTryWatchEnd(bool isShow) {
    tryWatchEnd = isShow;
    update();
  }

  Future<void> updateVideoDetail() async {
    if (videoId == 0) return;
    try {
      final result = await httpInstance.get<PlayVideoDetailModel>(
          url: "video/getVideoById",
          complete: PlayVideoDetailModel.fromJson,
          queryMap: {"videoId": videoId});

      if (result == null) return;
      videoDetail = result;
      if (videoUrl.value.isEmpty || videoUrl.value != result.videoUrl) {
        videoUrl.value = result.videoUrl;
      }
      if (authKey.value.isEmpty || authKey.value != result.authKey) {
        authKey.value = result.authKey;
      }
      if (cdnId.value.isEmpty) {
        cdnId.value = result.cdnRes.id;
      }
      canWatch = result.canWatch;
      _playerController.setCanWatch(canWatch: canWatch);
      update();
    } catch (_) {}
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    debugPrint("changeLine: ${resp.vip} ${Get.find<UserService>().isVIP}");
    if (resp.vip && Get.find<UserService>().isVIP == false) {
      closeChangeLineDialog();
      SmartDialog.showToast("会员专属线路，请先开通会员", alignment: Alignment.center);
      return;
    }

    cdnId.value = resp.id;
    update();
    closeChangeLineDialog();
  }

  void closeChangeLineDialog() {
    SmartDialog.dismiss(tag: changeLineDialogTag);
  }

  void getAllLines() async {
    final result = await Api.fetchCdnLines();
    if (result == null) return;
    lines = result;
    update();
  }

  bool _isBuying = false;

  Future<void> buyVideo() async {
    if (_isBuying) return;
    if (videoDetail?.canWatch == true) return;
    _isBuying = true;
    update();
    SmartDialog.showLoading(msg: "购买中...", alignment: Alignment.center);
    try {
      _isBuying = true;
      final _ = await httpInstance
          .post(url: "tran/pur/video", body: {"videoId": videoId});
      SmartDialog.dismiss();
      SmartDialog.showToast("购买成功!", alignment: Alignment.center);
      await updateVideoDetail();
      _userService.updateAPIAssetsInfo();
    } catch (_) {
    } finally {
      SmartDialog.dismiss();
      _isBuying = false;
      update();
    }
  }

  List<VideoBaseModel> guessLikeItems = [];

  Future<void> getGuessLikeItems() async {
    try {
      final result = await httpInstance.get(
        url: 'video/guessLike',
        queryMap: {
          'videoId': videoId,
        },
        complete: VideoBaseModel.fromJson,
      );
      if (result == null) return;
      guessLikeItems = result;
      update();
    } catch (e) {
      debugPrint("getGuessLikeItems error: $e");
    }
  }

  bool _isUpdatingLike = false;

  Future<void> updateLike() async {
    if (videoDetail == null) return;
    if (_isUpdatingLike == true) return;
    _isUpdatingLike = true;
    try {
      await httpInstance.post(
          url: videoDetail!.like == true ? 'video/cancelLike' : 'video/like',
          body: {"videoId": videoDetail!.videoId});
      // videoDetail!.like = !videoDetail!.like;

      videoDetail = videoDetail!.copyWith(
          like: !videoDetail!.like!,
          fakeLikes:
              (videoDetail!.fakeLikes ?? 0) + (videoDetail!.like! ? 1 : -1));

      update();
    } finally {
      _isUpdatingLike = false;
    }
  }

  @override
  void onInit() {
    super.onInit();

    showAllEntranceAds(
        justBullet: true,
        dismissAction: () {
          updateVideoDetail();
          _playerController.bindPlayerEvents(
            playProgressCallback: _playerPlayProgressCallback,
            playStateCallback: _playerPlayStateCallback,
            playCompletedCallback: _playerPlayCompletedCallback,
          );
          getAllLines();
          _userService.updateAPIAssetsInfo();
          getGuessLikeItems();
        });
  }
}
