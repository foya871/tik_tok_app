import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../model/video_base_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import 'dou_yin_discover_tab_controller.dart';

class DouYinDiscoverTab extends GetView<DouYinDiscoverTabController> {
  final double topHeight;
  const DouYinDiscoverTab({super.key, required this.topHeight});

  Widget _buildTabBar() => TabBar(
        tabs: DouYinDiscoverTabController.tabs
            .map((e) => Tab(text: e.$1))
            .toList(),
        dividerHeight: 0,
        dividerColor: COLOR.transparent,
        indicator: const EasyFixedIndicator(height: 0, width: 0),
        labelStyle: TextStyle(
            color: COLOR.color_ff3c4d,
            fontSize: 16.w,
            fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_D3D3D3,
          fontSize: 15.w,
        ),
        labelPadding: EdgeInsets.zero,
        tabAlignment: TabAlignment.fill,
      );

  Widget _buildTabBarView() => TabBarView(
          children: DouYinDiscoverTabController.tabs.mapIndexed((i, e) {
        final tabKey = BaseRefreshTabIndexKey(i);
        return BaseRefreshTabWidget(
          controller,
          tabKey: tabKey,
          child: CustomScrollView(
            slivers: [
              Obx(() {
                final data = controller.getData<VideoBaseModel>(tabKey);
                final dataInited = controller.dataInited(tabKey);
                return HeightedGridView.sliver(
                  crossAxisCount: 2,
                  itemCount: data.length,
                  itemBuilder: (ctx, i) => VideoBaseCell.bigVertical(
                    video: data[i],
                    onTap: () => Get.toShortVideoPlay(
                      data,
                      initVideoId: data[i].videoId,
                    ),
                  ),
                  rowSepratorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
                  noData: dataInited,
                );
              })
            ],
          ),
        ).baseMarginHorizontal.keepAlive;
      }).toList());

  @override
  Widget build(BuildContext context) => Scaffold(
        body: DefaultTabController(
          length: DouYinDiscoverTabController.tabs.length,
          initialIndex: DouYinDiscoverTabController.defaultTabIndex,
          child: Column(
            children: [
              _buildTabBar(),
              Expanded(child: _buildTabBarView()),
            ],
          ).marginTop(topHeight),
        ),
      );
}
