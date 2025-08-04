import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/extensions/duration.dart';

import 'player_controller.dart';

class ControlDuration extends StatefulWidget {
  const ControlDuration({super.key, required this.tag});
  final String tag;

  @override
  State<ControlDuration> createState() => _ControlDurationState();
}

class _ControlDurationState extends State<ControlDuration> {
  late PlayerController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find(tag: widget.tag);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PlayerController>(
      tag: widget.tag,
      builder: (controller) {
        return Text(
          controller.videoDuration.label(reference: controller.videoDuration),
        );
      },
    );
  }
}
