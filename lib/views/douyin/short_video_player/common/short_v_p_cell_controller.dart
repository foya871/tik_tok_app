import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barrage/flutter_barrage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../components/popups/buy_fail_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/advertisements/ad_resp_model.dart';
import '../../../../model/comment/comment_model.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/busy_future.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/init_ad_vertisement_info.dart';
import '../../../../utils/logger.dart';
import '../../../../utils/time_utils.dart';
import '../short_video_player_page_controller.dart';
import 'popup/short_confirm_buy_video_bottom_sheet.dart';
import 'short_video_model.dart';

class ShortVPCellController extends GetxController with BusyFuture, StateMixin {
  late final ShortVideoModel _video;
  final _videoInited = Completer<bool>(); // _video 是否初始化

  final showMuteButton = kIsWeb;
  final initVolume = kIsWeb ? .0 : 100.0;

  late final muted = false.obs;

  final playerController = GenericPlayerController();
  late ShortVideoPlayerPageController pageController;
  final List<AdvertisementInfos> topAds = [];
  final topAdsClosed = false.obs;
  final clearMode = false.obs;

  late final StreamSubscription? _settingPlaySpeedSubs;
  late final StreamSubscription? _settingBarrageSubs;

  late final int _initTime;
  // 弹幕
  final barrageLoaded = false.obs;
  final barrageInitBullets = <Bullet>[];
  final barrageController = BarrageWallController(
      timelineNotifier: ValueNotifier<BarrageValue>(BarrageValue()));
  Duration playPostion = Duration.zero;
  bool playing = false;

  ///清屏模式
  void toggleClearMode() {
    clearMode.value = !clearMode.value;
    update();
  }

  void init(
    ShortVideoModel video, {
    required ShortVideoPlayerPageController pageController,
  }) {
    logger.d('init video index:${video.index}, ${video.base.title}');
    if (!_videoInited.isCompleted) {
      _video = video;
      this.pageController = pageController;
      _settingPlaySpeedSubs = storageService.listen(
        StorageKey.shortSettingPlaySpeed,
        (_) => _refreshSettingPlaySpeed(),
      );
      _settingBarrageSubs = storageService.listen(
        StorageKey.shortSettingBarrage,
        (_) => _refreshSettingBarrage(),
      );

      _resetMuted(initVolume);
      _refreshSettingPlaySpeed();
      _refreshSettingBarrage();

      refreshPlayer();
      _videoInited.complete(true);
    }
  }

  ShortVideoModel get video => _video;

  void _refreshSettingPlaySpeed() {
    playerController.setSpeed(storageService.shortSettingPlaySpeed);
  }

  void _refreshSettingBarrage() {
    final open = storageService.shortSettingBarrage;
    if (open) {
      if (!barrageController.isEnabled) {
        barrageController.enable();
      }
    } else {
      if (barrageController.isEnabled) {
        barrageController.disable();
      }
      return;
    }
    if (barrageLoaded.isTrue) return;

    busyCall(
      'commentBullets',
      () async {
        final resp = await Api.getVideoAllCommentList(video.base.videoId);
        if (resp == null) return;
        barrageLoaded.value = true;
        if (resp.isEmpty) return;

        final bullets = _generateBarrageBullets(resp);
        barrageInitBullets.assignAll(bullets);
      },
    );
  }

  //
  // 按时间线 均匀分布
  // 如果在播放中途开启，之前不会显示
  List<Bullet> _generateBarrageBullets(List<CommentModel> comments) {
    if (comments.isEmpty) return [];
    const startOffsetTime = 3;
    const endOffsetTime = 3;
    final playTime = video.base.playTime - startOffsetTime - endOffsetTime;
    if (playTime <= 0) return []; // 时间也太短了吧..直接不显示
    final interval = (playTime * 1000) ~/ comments.length;
    return comments.mapIndexed(
      (i, e) {
        final showTime = startOffsetTime * 1000 + i * interval;
        return Bullet(
          child: Text(
            e.content,
            // '$showTime',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          showTime: showTime,
        );
      },
    ).toList();
  }

  void _playOrPause() {
    ///恢复初始1.0x速度
    Get.find<StorageService>().setShortSettings(playSpeed: 1.0);
    if (isClosed) return;
    if (pageController.pageVisible &&
        pageController.currentIndex == video.index) {
      if (!kIsWeb) {
        playerController.play();
      }
    } else {
      playerController.pause();
    }
  }

  void onTapCloseTopAds() => topAdsClosed.value = true;

  void onPageVisibleChange(bool pageVisible) => _playOrPause();

  void onPageIndexChange(int pageIndex) => _playOrPause();

  void onTapGoldBuy() => _buyAction();

  void onTapSelectCdnConfirm(CdnRsp cdnRsp) {
    // if (video.detail == null) return;
    // if (cdnRsp.id == video.detail!.cdnRes.id) return;
    // video.detail!.cdnRes = cdnRsp;
    // refreshPlayer();
  }

  void onToggleVolume() {
    if (muted.value) {
      playerController.setVolume(100);
    } else {
      playerController.setVolume(0);
    }
  }

  void _reloadAfterBuySuccess() {
    video.fetchDetail(forceRetry: true);
    waitLoadingDetail();
  }

  // 购买
  Future _buyAction() async {
    if (video.detail == null) return;
    final detail = video.detail!;
    final userService = Get.find<UserService>();
    final goldOk = userService.checkGold(detail.price);
    final couponOk = userService.checkGoldWathNum();
    if (!goldOk && !couponOk) {
      BuyFailDialog().show();
      return;
    }
    ShortConfirmBuyVideoBottomSheet(
      detail.price,
      onTapGoldBuy: goldOk
          ? () async {
              final ok = await FutureLoadingDialog(
                Api.buyVideoAction(videoId: detail.videoId),
                tips: '金币购买中...',
              ).show();
              if (ok != true) return;
              EasyToast.show('购买成功!');
              Get.find<UserService>().updateAPIAssetsInfo();
              _reloadAfterBuySuccess();
            }
          : null,
      onTapCouponBuy: couponOk
          ? () async {
              final ok = await FutureLoadingDialog(
                Api.buyVideoByCoupon(detail.videoId, isShort: true),
                tips: '观影券使用中...',
              ).show();
              if (ok != true) return;
              EasyToast.show('使用成功!');
              Get.find<UserService>().updateAPIUserInfo();
              _reloadAfterBuySuccess();
            }
          : null,
    ).show();
  }

  // Future<void> toggleMute() async {
  //   final volume = webVolume.value;
  //   if (volume != 100) {
  //     await player?.setVolume(100);
  //     webVolume.value = 100;
  //   } else {
  //     await player?.setVolume(0);
  //     webVolume.value = 0;
  //   }
  // }

  Future<void> refreshPlayer() async {
    final detail = await _video.fetchDetail();
    if (isClosed) return;
    if (detail == null) return;
    final videoURL = detail.authPlayUrl;
    logger.d('播放地址>>>>>$videoURL');
    // 全部刷新
    change(null, status: RxStatus.success());
  }

  bool _playEndAddStatisticsTimes = false;
  bool _playStartAddStatisticsTimes = false;

  void _addStatisticsTimes(bool isCompleted) {
    int millisecondsSinceEpoch = DateTime.now().millisecondsSinceEpoch;

    httpInstance.post(url: "video/addStatisticsTimes", body: {
      "videoId": video.base.videoId,
      "complete": isCompleted,
      "duration": TimeUtils.calculateSecondsDifferenceFromTimestamp(
          _initTime, millisecondsSinceEpoch),
      "progress": playPostion.inSeconds,
    });
  }

  void onPlayCompleted(bool completed) {
    if (isClosed) return;
    if (!completed) return;
    pageController.onPlayerCompleted();
    if (_playEndAddStatisticsTimes) {
      return;
    }
    _playEndAddStatisticsTimes = true;
    _addStatisticsTimes(true);
    // ShortReasonTypeDialog(video.detail!.reasonType).showUnique();
  }

  void _resetMuted(double volume) {
    muted.value = volume == .0;
  }

  void onVolume(double vol) {
    if (isClosed) return;
    _resetMuted(vol);
    // pageController.volume = vol;
  }

  void _notifyBarrage() {
    if (isClosed) return;
    barrageController.timelineNotifier?.value = BarrageValue(
      timeline: playPostion.inMilliseconds,
      isPlaying: playing,
    );
  }

  void onPlayPosition(Duration duration) {
    playPostion = duration;
    _notifyBarrage();
    if (_playStartAddStatisticsTimes) {
      return;
    }

    if (duration.inSeconds > 10 && _playStartAddStatisticsTimes == false) {
      _playStartAddStatisticsTimes = true;
      _addStatisticsTimes(false);
    }
  }

  void onPlayOrPaused(bool play) {
    playing = play;
    _notifyBarrage();
  }

  void waitLoadingDetail({bool forceRetry = false}) async {
    change(null, status: RxStatus.loading());
    await _videoInited.future;
    await _video.fetchDetail(forceRetry: forceRetry);
    if (isClosed) return;
    if (_video.detail == null) {
      change(null, status: RxStatus.error());
    } else {
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    _initTime = DateTime.now().millisecondsSinceEpoch;
    topAds.assignAll(
      initSequenceAdvertisementInfo(AdPlaceNameEnum.PLAY_WIDGET),
    );
    logger.d('Short cell set onInit ...');
    waitLoadingDetail();

    super.onInit();
  }

  @override
  void onClose() {
    logger
        .d('short player dispose index:${_video.index}, ${_video.base.title}');
    // _disposePlayer();
    _settingPlaySpeedSubs?.cancel();
    _settingBarrageSubs?.cancel();

    barrageController.dispose();

    super.onClose();
  }
}
