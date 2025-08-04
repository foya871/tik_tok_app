import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
// import 'package:media_kit_video/media_kit_video_controls/src/controls/extensions/duration.dart';

import 'player_controller.dart';

class ControlSeedSpeed extends StatefulWidget {
  const ControlSeedSpeed({super.key, required this.tag});
  final String tag;

  @override
  State<ControlSeedSpeed> createState() => _ControlSeedSpeedState();
}

class _ControlSeedSpeedState extends State<ControlSeedSpeed> {
  late PlayerController controller;

  static const animDuration = Duration(milliseconds: 300);
  static const animCurve = Curves.easeInOut;

  static const double minWidth = 12;
  // static const double maxWidth = 124;

  double testWidth = 12.w;
  Color testColor = Colors.white;

  @override
  void initState() {
    controller = Get.find(tag: widget.tag);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AnimatedContainer(
            duration: animDuration,
            curve: animCurve,
            width: testWidth == minWidth
                ? MediaQuery.of(context).size.width - 20.w
                : MediaQuery.of(context).size.width - 132.w,
            child: SizedBox(
              height: 36,
              child: MaterialSeekBar(
                onSeekStart: () {},
                onSeekEnd: () {},
              ),
            ),
          ),
        ),
      ],
    );
  }
}
