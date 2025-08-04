import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/views/mine/my_watch_history/my_watch_video_history_page_controller.dart';

import '../../../components/aspect_video_view.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/text_view.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/color.dart';

class MyWatchVideoHistoryPage
    extends GetView<MyWatchHistoryVideoPageController> {
  const MyWatchVideoHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "观看记录",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
          child: BaseRefreshWidget(
            controller,
            enableLoad: false,
            child: PagedMasonryGridView.count(
                mainAxisSpacing: 12.w,
                crossAxisSpacing: 8.w,
                crossAxisCount: 2,
                padding: EdgeInsets.only(top: 20.w, right: 15.w, left: 15.w),
                pagingController: controller.pagingController,
                builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
                    firstPageProgressIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    newPageProgressIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    noMoreItemsIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, value, index) {
                      return GestureDetector(
                        onTap: () {
                          if (value.videoMark == 1) {
                            Get.toVideoPlayByVideoId(
                                videoId: value.videoId ?? 0);
                          } else {
                            final convertVideos = controller
                                .pagingController.itemList!
                                .where((ele) => ele.videoMark == 2)
                                .toList();
                            Get.toShortVideoPlay(
                              convertVideos,
                              initVideoId: value.videoId,
                            );
                          }
                        },
                        behavior: HitTestBehavior.opaque,
                        child: AspectVideoView(
                          item: value,
                          width: 162.w,
                          height: value.videoMark == 1 ? 98 : 229,
                        ),
                      );
                    })),
          ),
        ),
      ],
    );
  }
}
