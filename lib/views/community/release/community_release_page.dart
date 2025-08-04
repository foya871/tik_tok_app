import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/release/community_release_page_controller.dart';
import 'package:tik_tok_app/views/community/release/community_release_topic_page.dart';
import 'package:tik_tok_app/views/community/release/community_release_video_page.dart';

class CommunityReleasePage extends GetView<CommunityReleasePageController> {
  const CommunityReleasePage({super.key});

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      centerTitle: true,
      title: _buildTabBar(),
    );
  }

  _buildTabBar() {
    var indicatorColor = COLOR.color_f50b4c;
    var selectedColor = COLOR.white;
    var unselectedColor = COLOR.white_50;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 17.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 17.w,
      fontWeight: FontWeight.w500,
    );

    return SizedBox(
      width: 185.w,
      child: TabBar(
        controller: controller.tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        indicatorColor: indicatorColor,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(left: 30.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        tabs: const [
          Tab(text: '发帖子'),
          Tab(text: '发抖音'),
        ],
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: const [
        CommunityReleaseTopicPage(), //发帖子
        CommunityReleaseVideoPage(), //发抖音
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: _buildAppBar(context),
      body: Column(
        children: <Widget>[
          Divider(
            color: COLOR.color_19ffffff,
            thickness: 1.w,
            height: 0.w,
          ),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
