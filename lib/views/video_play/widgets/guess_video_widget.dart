import 'package:tik_tok_app/components/general_video_cell/general_video_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../controller.dart';

class GuessVideoWidget extends StatefulWidget {
  final String controllerTag;
  final int videoId;
  const GuessVideoWidget({
    super.key,
    required this.controllerTag,
    required this.videoId,
  });

  @override
  State<GuessVideoWidget> createState() => _GuessVideoWidgetState();
}

class _GuessVideoWidgetState extends State<GuessVideoWidget> {
  late final VideoPlayByVideoIdController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(VideoPlayByVideoIdController(videoId: widget.videoId),
        tag: widget.controllerTag);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VideoPlayByVideoIdController>(
      tag: widget.controllerTag,
      init: controller,
      initState: (_) {},
      builder: (_) {
        return MasonryGridView(
          padding: EdgeInsets.only(left: 10, right: 10, bottom: 10.h),
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 10.w,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2),
          children: List.generate(
            controller.guessLikeItems.length,
            (index) => GeneralVideoCell.long(
              coverImageUrl: controller.guessLikeItems[index].hCover,
              title: controller.guessLikeItems[index].title,
              playTime: controller.guessLikeItems[index].playTime,
              watchNum: controller.guessLikeItems[index].fakeWatchNum,
              videoType: controller.guessLikeItems[index].videoType,
              price: controller.guessLikeItems[index].price,
              videoId: controller.guessLikeItems[index].videoId,
            ),
          ),
        );
      },
    );
  }
}
