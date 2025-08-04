import 'package:flutter/material.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

class ControlFullScreen extends StatefulWidget {
  const ControlFullScreen({super.key});

  @override
  State<ControlFullScreen> createState() => _ControlFullScreenState();
}

class _ControlFullScreenState extends State<ControlFullScreen> {
  @override
  Widget build(BuildContext context) {
    return isFullscreen(context)
        ? MaterialFullscreenButton(
            icon: Image.asset(
            AppImagePath.player_full_screen_exit,
            width: 24,
            height: 24,
          ))
        : MaterialFullscreenButton(
            icon: Image.asset(
            AppImagePath.player_full_screen,
            width: 24,
            height: 24,
          ));
  }
}
