import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import '../controller.dart';

class ActionWidgets extends StatefulWidget {
  final String controllerTag;
  final int videoId;
  final void Function() onShowChangeLineDialog;
  const ActionWidgets({
    super.key,
    required this.controllerTag,
    required this.videoId,
    required this.onShowChangeLineDialog,
  });

  @override
  State<ActionWidgets> createState() => _ActionWidgetsState();
}

class _ActionWidgetsState extends State<ActionWidgets> {
  late final VideoPlayByVideoIdController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(VideoPlayByVideoIdController(videoId: widget.videoId),
        tag: widget.controllerTag);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "简介",
            style: TextStyle(
                fontSize: 15.sp,
                color: const Color(0xffffffff),
                fontWeight: FontWeight.w600),
          ),
          Row(
            spacing: 24.w,
            children: [
              GestureDetector(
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
                              ? AppImagePath.player_ic_star_1
                              : AppImagePath.player_ic_star_0,
                          width: 16.w,
                        );
                      },
                    ),
                    Text("收藏",
                        style: TextStyle(
                            fontSize: 15.sp, color: const Color(0xff999999))),
                  ],
                ),
              ),
              GestureDetector(
                onTap: widget.onShowChangeLineDialog,
                child: Row(
                  spacing: 4.w,
                  children: [
                    Image.asset(AppImagePath.player_ic_cdn_line, width: 16.w),
                    Text("线路",
                        style: TextStyle(
                            fontSize: 15.sp, color: const Color(0xff999999))),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
