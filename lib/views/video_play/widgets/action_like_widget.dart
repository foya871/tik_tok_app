import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import '../controller.dart';

class ActionLikeWidget extends StatefulWidget {
  const ActionLikeWidget(
      {super.key, required this.controllerTag, required this.videoId});
  final String controllerTag;
  final int videoId;

  @override
  State<ActionLikeWidget> createState() => _ActionLikeWidgetState();
}

class _ActionLikeWidgetState extends State<ActionLikeWidget> {
  late final VideoPlayByVideoIdController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(VideoPlayByVideoIdController(videoId: widget.videoId),
        tag: widget.controllerTag);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.updateLike();
      },
      child: Row(
        spacing: 4.w,
        children: [
          GetBuilder<VideoPlayByVideoIdController>(
            tag: widget.controllerTag,
            init: controller,
            builder: (_) {
              return Image.asset(
                controller.videoDetail?.like == true
                    ? AppImagePath.player_ic_like_1
                    : AppImagePath.player_ic_like_0,
                width: 16.w,
              );
            },
          ),
          Text("收藏",
              style:
                  TextStyle(fontSize: 15.sp, color: const Color(0xff999999))),
        ],
      ),
    );
  }
}
