import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/short_widget/video_base_or_ad_cell.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'controller.dart';

class VideoListByTagPage extends GetView<VideoListByTagController> {
  const VideoListByTagPage({super.key});

  Widget _buildSliverAppBarIsTitle() {
    return SliverAppBar(
      pinned: true, // 是否固定顶部
      floating: true, // 是否允许悬浮
      title: Obx(() => Text(controller.tagTitle.value)),
    );
  }

  Widget _buildSortTypeButtonView(String title, int sortType) {
    return Obx(() {
      Color textColor = controller.sortType.value == sortType
          ? Colors.white
          : const Color(0xff8e8e93);

      Color bgColor = controller.sortType.value == sortType
          ? const Color(0xffff3c4d)
          : const Color(0xff212326);

      return Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.w),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(18.w),
        ),
        child: Text(title, style: TextStyle(color: textColor)),
      ).onTap(() {
        controller.onSortTypeChange(sortType);
      });
    });
  }

  Widget _buildSliverAppBarIsSortType() {
    return SliverAppBar(
      pinned: true, // 是否固定顶部
      floating: false, // 是否允许悬浮
      leading: const SizedBox(),
      leadingWidth: 0,
      title: Row(
        spacing: 20.w,
        children: VideoListByTagController.sortTypes
            .map((e) => _buildSortTypeButtonView(
                e['title'] as String, e['value'] as int))
            .toList(),
      ),
    );
  }

  Widget _buildVideoList() {
    return RefreshIndicator(
      onRefresh: () async {
        controller.pagingController.refresh();
      },
      child: PagedMasonryGridView<int, dynamic>(
        padding: EdgeInsets.only(left: 10, right: 10, bottom: 10.h),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: controller.pagingController,
        // builderDelegate: PagedChildBuilderDelegate<dynamic>(
        //   itemBuilder: (context, item, index) => VideoBaseCell.small(video: item),
        // ),
        builderDelegate: PagedChildBuilderDelegate<dynamic>(
          itemBuilder: (context, item, index) => controller.isShort
              ? VideoBaseOrAdCell.bigVertical(item)
              : VideoBaseOrAdCell.small(item),
        ),
        gridDelegateBuilder: (int childCount) {
          return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Get.put(VideoListByTagController());

    return SafeArea(
      child: Scaffold(
        body: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxScrolled) {
            return [
              _buildSliverAppBarIsTitle(),
              _buildSliverAppBarIsSortType(),
            ];
          },
          body: _buildVideoList(),
        ),
      ),
    );
  }
}
