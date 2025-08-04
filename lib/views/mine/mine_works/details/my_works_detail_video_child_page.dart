import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_video_page_controller.dart';

import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/video_base_model.dart';

class MyWorksVideoDetailChildPage extends GetView<MyWorksVideoPageController> {
  int videoStatus;

  MyWorksVideoDetailChildPage({
    super.key,
    required this.videoStatus,
  });

  @override
  Widget build(BuildContext context) {
    controller.videoStatus = videoStatus;
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, VideoBaseModel>(
          pagingController: controller.pagingController,
          padding:
              EdgeInsets.only(top: 10.w, bottom: 15.w, left: 14.w, right: 14.w),
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return videoWorksItem(value);
              })),
    );
  }

  videoWorksItem(VideoBaseModel model) {
    return Container(
      width: double.infinity,
      height: 78,
      decoration: BoxDecoration(
        color: COLOR.white_10,
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          ImageView(src: model.hCover, width: 60.w, height: double.infinity),
          Expanded(
            child: TextView(
              text: controller.getStatus(videoStatus, model),
              color: videoStatus == 3 ? COLOR.color_f50d4b : COLOR.white,
              fontSize: 12.w,
            ).marginLeft(12.w),
          ),
        ],
      ),
    ).marginBottom(8.w);
  }
}
