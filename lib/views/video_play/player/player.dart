import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// import 'package:flutter_template/components/video_player_controls/src/rate.dart';
// import 'package:flutter_template/components/video_player_controls/src/seed_speed.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/video_play/player/player_loading.dart';

import '../widgets/back.dart';
import 'control_duration.dart';
import 'control_full_screen.dart';
import 'control_position.dart';
import 'player_controller.dart';
// import 'seed_speed.dart';
import 'package:tik_tok_app/views/player/views/media_kit_common_controls.dart'
    as custom;

class VideoPlayer extends StatefulWidget {
  const VideoPlayer({
    super.key,
    required this.videoUrl,
    required this.videoId,
    required this.width,
    required this.height,
    this.fit = BoxFit.scaleDown,
  });
  final String videoUrl;
  final int videoId;
  final int width;
  final int height;
  final BoxFit fit;

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late final PlayerController controller;
  late final String controllerTag;

  @override
  void initState() {
    controllerTag = Utils.generatePlayerControllerTag(widget.videoId);
    controller = Get.find(tag: controllerTag);

    if (widget.videoUrl.isNotEmpty) {
      controller.openVideo(widget.videoUrl);
    }
    super.initState();
    // widget.controller.initPlayer(widget.videoUrl);
  }

  List<Widget> _buildBottomButtonBar() {
    return [
      ControlPosition(tag: controllerTag),
      Expanded(
        child: SizedBox(
          height: 36,
          child: MaterialSeekBar(
            onSeekStart: () {},
            onSeekEnd: () {},
          ),
        ),
      ),
      ControlDuration(tag: controllerTag),
      const ControlFullScreen(),
    ];
  }

  List<Widget> _buildTopButtonBar() {
    return [const PlayerBackButton()];
  }

  double get _videoAsp {
    var w = widget.width * 1.0;
    if (w == 0) w = 16.0;
    var h = widget.height * 1.0;
    if (h == 0) w = 9.0;
    return w / h;
  }

  @override
  Widget build(BuildContext context) {
    // MaterialVideoControlsThemeData themeData = MaterialVideoControlsThemeData(
    //   displaySeekBar: false,
    //   seekOnDoubleTap: true,
    //   volumeGesture: true,
    //   brightnessGesture: true,
    //   seekGesture: true,
    //   visibleOnMount: true,
    //   controlsHoverDuration: const Duration(seconds: 5),
    //   seekBarMargin: EdgeInsets.only(left: 12.w, right: 12.w),
    //   buttonBarHeight: 36,
    //   topButtonBarMargin: EdgeInsets.only(left: 2.w, right: 12.w),
    //   topButtonBar: _buildTopButtonBar(),
    //   bottomButtonBar: _buildBottomButtonBar(),
    //   seekBarAlignment: Alignment.center,
    // );
    return GetBuilder<PlayerController>(
      tag: controllerTag,
      init: controller,
      builder: (_) {
        const themColor = COLOR.aiPrimary;
        const themeData = MaterialVideoControlsThemeData(
          seekBarPositionColor: themColor,
          seekBarThumbColor: themColor,
          seekBarAlignment: Alignment.center,
        );
        final videoH = Get.width / (16.0 / 9.0);
        final controls = MaterialVideoControlsTheme(
          normal: themeData,
          fullscreen: themeData,
          child: custom.MediaKitCommonControls(
            buildContext: context,
            viewSize: Size(Get.width, videoH),
            texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
            asp: _videoAsp,
          ),
        );
        if (_.playerController != null) {
          return Video(
            key: widget.key,
            fit: widget.fit,
            controls: (state) => controls,
            controller: _.playerController!,
            onEnterFullscreen: () async {},
            onExitFullscreen: () async {},
          );
        }
        return const Center(child: PlayerLoading());
      },
    );
  }

  @override
  void didUpdateWidget(covariant VideoPlayer oldWidget) {
    debugPrint("didUpdateWidget oldWidget.videoUrl ${oldWidget.videoUrl}");
    debugPrint("didUpdateWidget widget.videoUrl ${widget.videoUrl}");
    debugPrint("didUpdateWidget oldWidget.videoId ${oldWidget.videoId}");
    debugPrint("didUpdateWidget widget.videoId ${widget.videoId}");
    debugPrint("didUpdateWidget oldWidget.fit ${oldWidget.fit}");
    debugPrint("didUpdateWidget widget.fit ${widget.fit}");

    if (oldWidget.videoUrl != widget.videoUrl && widget.videoUrl.isNotEmpty) {
      controller.changeVideo(widget.videoUrl);
    }

    super.didUpdateWidget(oldWidget);
  }
}

class PlayerSliverPersistentHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  Widget player;
  double maxExtentHeight;
  double minExtentHeight;

  PlayerSliverPersistentHeaderDelegate({
    required this.player,
    required this.maxExtentHeight,
    required this.minExtentHeight,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: player);
  }

  @override
  double get maxExtent => maxExtentHeight;

  @override
  double get minExtent => minExtentHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
