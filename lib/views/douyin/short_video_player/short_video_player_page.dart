import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../../player/views/av_player_loading.dart';
import 'common/short_v_p_ad_cell.dart';
import 'common/short_v_p_cell.dart';
import 'common/short_video_model.dart';
import 'short_video_player_page_controller.dart';

class ShortVideoPlayerPage extends GetWidget<ShortVideoPlayerPageController> {
  final ShortVideoPlayerMode mode;
  final int? loadType;
  const ShortVideoPlayerPage.local({super.key})
      : mode = ShortVideoPlayerMode.local,
        loadType = null;
  const ShortVideoPlayerPage.remote({required this.loadType, super.key})
      : mode = ShortVideoPlayerMode.remote;

  bool get isLocal => mode == ShortVideoPlayerMode.local;

  Widget _buildMainArea(
      ShortVideoPlayerPageController controller, double topHeight) {
    return RefreshIndicator(
      onRefresh: () => Future.sync(
        () => controller.pagingController.refresh(),
      ),
      notificationPredicate:
          !isLocal ? defaultScrollNotificationPredicate : (_) => false,
      child: PagedPageView<int, ShortVideoOrAdModel>(
        pageController: controller.pageController,
        pagingController: controller.pagingController,
        scrollDirection: Axis.vertical,
        builderDelegate: PagedChildBuilderDelegate(
          itemBuilder: (context, item, index) {
            if (item is AdvertisementInfos) {
              return ShortVPAdCell(item);
            } else if (item is ShortVideoModel) {
              return ShortVPCell(
                item,
                controller: controller.findCellController(index, item),
                topHeight: topHeight,
                uiLayerBottomMargin:
                    isLocal ? (ScreenUtil().bottomBarHeight + 50) : 50,
                seekBarAlignment:
                    isLocal ? Alignment.center : Alignment.bottomCenter,
                bottomButtonBarMargin: isLocal
                    ? EdgeInsets.only(
                        bottom: ScreenUtil().bottomBarHeight,
                        left: 10.w,
                        right: 8.w)
                    : null,
              );
            } else {
              assert(false, "??");
              return const SizedBox.shrink();
            }
          },
          firstPageProgressIndicatorBuilder: (context) =>
              const AvPlayerLoading(),
          newPageProgressIndicatorBuilder: (context) => const AvPlayerLoading(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          firstPageErrorIndicatorBuilder: (context) => BaseErrorWidget(
            onTap: controller.pagingController.refresh,
          ),
          newPageErrorIndicatorBuilder: (context) => BaseErrorWidget(
            onTap: controller.pagingController.retryLastFailedRequest,
          ),
        ),
        onPageChanged: controller.onPageIndexChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    controller.init(mode, loadType: loadType);
    final appBar = isLocal
        ? ExtendTransparentAppBar(
            backColor: COLOR.white,
            actions: [
              Image.asset(
                AppImagePath.short_search,
                width: 24.w,
                height: 24.w,
              ).onTap(() => Get.toNamed(Routes.search)),
              14.horizontalSpace,
            ],
          )
        : null;
    final topHeight =
        (appBar?.preferredSize.height ?? 56) + ScreenUtil().statusBarHeight;
    return VisibilityDetector(
      key: Key('short-video-page-$mode-$loadType-$hashCode'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 1) {
          controller.onVisibleChange(true);
        } else if (info.visibleFraction == 0) {
          // 可能已经卸载了
          try {
            controller.onVisibleChange(false);
          } catch (e) {
            // ignore
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: isLocal,
        appBar: appBar,
        body: _buildMainArea(controller, topHeight),
      ),
    );
  }
}
