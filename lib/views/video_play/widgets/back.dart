import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/fullscreen.dart';

/// Material design fullscreen button.
class PlayerBackButton extends StatelessWidget {
  const PlayerBackButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        debugPrint("onPressed");
        debugPrint("isFullscreen(context) ${isFullscreen(Get.context!)}");
        debugPrint("isFullscreen(context) ${isFullscreen(context)}");

        if (isFullscreen(context)) {
          toggleFullscreen(context);
        } else {
          Get.back();
        }
      },
      icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xffffffff)),
    );
  }
}
