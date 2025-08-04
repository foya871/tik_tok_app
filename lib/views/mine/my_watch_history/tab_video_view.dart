import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../model/video_base_model.dart';
import '../../../../services/user_service.dart';
import 'my_watch_history_page_controller.dart';

class TabVideoView extends StatefulWidget {
  final int videoMark;

  const TabVideoView({super.key, required this.videoMark});

  @override
  State<TabVideoView> createState() => _TabVideoViewState();
}

class _TabVideoViewState extends State<TabVideoView> {
  final controller = Get.find<MyWatchHistoryPageController>();
  final userService = Get.find<UserService>();
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, VideoBaseModel> pagingControllersLong =
      PagingController(firstPageKey: 1);
  final PagingController<int, VideoBaseModel> pagingControllersShort =
      PagingController(firstPageKey: 1);

  int pageIndexLong = 1;
  int pageIndexShort = 1;

  getMyCollectionVideos({required bool isRefresh, required int type}) {
    if (isRefresh) {
      if (type == 1) {
        pageIndexLong = 1;
      } else {
        pageIndexShort = 1;
      }
    }
    Api.getMyWatchHistoryVideos(
      videoMark: type,
      page: type == 1 ? pageIndexLong : pageIndexShort,
    ).then((response) {
      if (isRefresh) {
        if (type == 1) {
          pagingControllersLong.refresh();
        } else {
          pagingControllersShort.refresh();
        }
      }
      if (response.isNotEmpty) {
        if (type == 1) {
          pagingControllersLong.appendPage(response, pageIndexLong);
          pageIndexLong++;
        } else {
          pagingControllersShort.appendPage(response, pageIndexShort);
          pageIndexShort++;
        }
      } else {
        if (type == 1) {
          pagingControllersLong.appendLastPage([]);
        } else {
          pagingControllersShort.appendLastPage([]);
        }
      }
      if (type == 1) {
        controller.isNeedRefreshVideoLong.value = false;
      } else {
        controller.isNeedRefreshVideoShort.value = false;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    everAll(
        [controller.isNeedRefreshVideoLong, controller.isNeedRefreshVideoShort],
        (callback) {
      if (controller.isNeedRefreshVideoLong.value) {
        refreshController.callRefresh();
      }
      if (controller.isNeedRefreshVideoShort.value) {
        refreshController.callRefresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      refreshOnStart: true,
      onRefresh: () {
        getMyCollectionVideos(isRefresh: true, type: widget.videoMark);
      },
      onLoad: () {
        getMyCollectionVideos(isRefresh: false, type: widget.videoMark);
      },
      child: PagedGridView(
        pagingController: widget.videoMark == 1
            ? pagingControllersLong
            : pagingControllersShort,
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return VideoBaseCell.small(video: value);
          },
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14.w,
          crossAxisSpacing: 14.w,
        ),
      ),
    );
  }
}
