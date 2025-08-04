import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../../components/aspect_video_view.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/color.dart';
import 'user_list_video_controller.dart';

class UserListVideoPage extends StatelessWidget {
  const UserListVideoPage({super.key, required this.userId});
  final int userId;

  @override
  Widget build(BuildContext context) {
    final UserListVideoController controller = Get.put(
        UserListVideoController(userId: userId),
        tag: userId.toString());

    return Scaffold(
      backgroundColor: COLOR.color_161824,
      body: _buildVideoPageView(controller),
    );
  }

  _buildVideoPageView(UserListVideoController logic) {
    return RefreshIndicator(
        child: PagedMasonryGridView.count(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 8.w,
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          crossAxisCount: 2,
          pagingController: logic.pagingController,
          builderDelegate:
              PagedChildBuilderDelegate(itemBuilder: (context, item, index) {
            return AspectVideoView(
              item: item as VideoBaseModel,
              width: 162.w,
              height: item.videoMark == 1 ? 98.h : 229.h,
            ).onTap(() {
              Get.toShortVideoPlay(
                logic.pagingController.itemList ?? [],
                initVideoId: item.videoId,
              );
            });
          }, noItemsFoundIndicatorBuilder: (context) {
            return const NoData();
          }, noMoreItemsIndicatorBuilder: (context) {
            return const NoMore();
          }),
        ),
        onRefresh: () async {
          logic.pagingController.refresh();
        });
  }
}
