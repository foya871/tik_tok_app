import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/text_view.dart';
import 'tab_community_view.dart';
import 'my_watch_history_page_controller.dart';
import 'tab_video_view.dart';

class MyWatchHistoryPage extends GetView<MyWatchHistoryPageController> {
  const MyWatchHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('观看历史'),
        actions: [
          TextView(
            text: "全部删除",
            fontSize: 15.w,
            color: Colors.white,
          ).onOpaqueTap(() {
            controller.deleteAll();
          }),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabBar(),
        Expanded(
          child: TabBarView(controller: controller.tabController, children: [
            const TabVideoView(videoMark: 1).keepAlive,
            const TabCommunityView().keepAlive,
            const TabVideoView(videoMark: 2).keepAlive,
            const TabVideoView(videoMark: 2).keepAlive,
          ]),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) => Tab(text: e.item1)).toList(),
        labelStyle: TextStyle(
          color: Colors.white,
          fontSize: 14.sp,
        ),
        indicatorColor: const Color(0xFFF6C900),
        unselectedLabelStyle: TextStyle(
          color: const Color(0xFF666665),
          fontSize: 14.sp,
        ),
        dividerHeight: 0,
        labelPadding: EdgeInsets.symmetric(horizontal: 15.w),
      ),
    );
  }
}
