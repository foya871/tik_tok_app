import 'package:tik_tok_app/components/general_video_cell/general_video_cell.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'controller.dart';

class VideoStationMorePage extends StatefulWidget {
  const VideoStationMorePage({
    super.key,
    required this.stationId,
  });
  final int stationId;

  @override
  _VideoStationMorePageState createState() => _VideoStationMorePageState();
}

class _VideoStationMorePageState extends State<VideoStationMorePage> {
  late VideoStationMoreController controller;

  @override
  void initState() {
    controller = Get.find<VideoStationMoreController>(
        tag: "station_${widget.stationId}");
    super.initState();
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Obx(() => Text(controller.stationName.value)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(),
        body: GetBuilder<VideoStationMoreController>(
          tag: "station_${widget.stationId}",
          builder: (controller) {
            return EasyRefresh(
              controller: controller.easyRefreshController,
              onRefresh: () {
                controller.pagingController.refresh();
              },
              child: PagedMasonryGridView<int, VideoBaseModel>(
                pagingController: controller.pagingController,
                mainAxisSpacing: 12.w,
                crossAxisSpacing: 6.w,
                showNewPageProgressIndicatorAsGridChild: false,
                showNewPageErrorIndicatorAsGridChild: false,
                showNoMoreItemsIndicatorAsGridChild: false,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                builderDelegate: PagedChildBuilderDelegate(
                  // stationVideoType	integer($int32)
                  // 频道类型，区分长短视频: 1-长 2-短
                  itemBuilder: (context, value, index) =>
                      controller.stationVideoMark == 1
                          ? GeneralVideoCell.long(
                              coverImageUrl: value.hCover ?? "",
                              title: value.title ?? "",
                              playTime: value.playTime ?? 0,
                              watchNum: value.fakeWatchNum ?? 0,
                              videoType: value.videoType ?? 0,
                              price: value.price ?? 0,
                              videoId: value.videoId ?? 0,
                            )
                          : GeneralVideoCell.short(
                              coverImageUrl: value.hCover ?? "",
                              title: value.title ?? "",
                              playTime: value.playTime ?? 0,
                              watchNum: value.fakeWatchNum ?? 0,
                              videoType: value.videoType ?? 0,
                              price: value.price ?? 0,
                              videoId: value.videoId ?? 0,
                              onTap: () {
                                Get.toShortVideoPlay(
                                  controller.pagingController.itemList ?? [],
                                  initVideoId: value.videoId,
                                );
                              },
                            ),
                ),
                gridDelegateBuilder: (int childCount) {
                  return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
