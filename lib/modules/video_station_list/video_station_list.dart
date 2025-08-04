import 'package:tik_tok_app/components/ad_cells/ad_list_cell.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/video_station_cell/video_station_cell.dart';
import 'package:tik_tok_app/model/video_station_cell_model/video_station_cell_model.dart';
// import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'video_station_list_controller.dart';

class VideoStationList extends GetView<VideoStationListController> {
  const VideoStationList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: AdListCell.banner(AdPlaceNameEnum.NDD_BANNER)
                .marginSymmetric(horizontal: 14.w),
          ),
          SizedBox(height: 12.w).sliver,
          SliverToBoxAdapter(
            child: AdListCell.appCircle(AdPlaceNameEnum.NDD_BANNER)
                .marginSymmetric(horizontal: 14.w),
          ),
        ];
      },
      body: EasyRefresh(
        controller: controller.easyRefreshController,
        onRefresh: () {
          controller.pagingController.refresh();
        },
        child: PagedListView.separated(
          padding: EdgeInsets.only(top: 14.w),
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<VideoStationCellModel>(
            firstPageErrorIndicatorBuilder: (context) => const NoData(),
            newPageErrorIndicatorBuilder: (context) => const NoData(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return VideoStationCell(
                station: value,
              );
            },
          ),
          separatorBuilder: (BuildContext context, int index) =>
              14.verticalSpace,
        ),
      ),
    );
  }
}
