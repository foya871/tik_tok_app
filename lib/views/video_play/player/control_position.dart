import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/extensions/duration.dart';

import 'player_controller.dart';

class ControlPosition extends StatefulWidget {
  const ControlPosition({super.key, required this.tag});
  final String tag;

  @override
  State<ControlPosition> createState() => _ControlPositionState();
}

class _ControlPositionState extends State<ControlPosition> {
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
          controller.playedPositionDuration
              .label(reference: controller.playedPositionDuration),
        );
      },
    );
  }
}
