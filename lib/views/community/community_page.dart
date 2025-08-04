import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/modules/fiction_list/module.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/community_chat_page.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/community/community_recommend_page.dart';
import 'package:tik_tok_app/views/community/picture/community_picture_page.dart';
import 'package:tik_tok_app/views/live/live_page.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      titleSpacing: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            width: 256.w,
            height: 36.w,
            padding: EdgeInsets.only(left: 15.w, right: 15.w),
            decoration: BoxDecoration(
              color: COLOR.white_10,
              borderRadius: BorderRadius.circular(4.w),
            ),
            alignment: Alignment.centerLeft,
            child: Text(
              '输入搜索内容',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 13.w,
              ),
            ),
          ).marginOnly(left: 14.w).onOpaqueTap(() {
            Get.toNamed(Routes.search);
          }),
          Container(
            width: 70.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: COLOR.white_10,
              borderRadius: BorderRadius.circular(4.w),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Image.asset(
                    AppImagePath.community_release_add,
                    width: 20.w,
                    height: 20.w,
                  ),
                  Text(
                    '发布',
                    style: TextStyle(
                      color: COLOR.color_f50d4b,
                      fontSize: 14.w,
                    ),
                  ).marginOnly(left: 2.w),
                ],
              ),
            ),
          ).marginOnly(right: 14.w).onOpaqueTap(() {
            Get.toNamed(Routes.communityRelease);
          }),
        ],
      ),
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
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      height: 30.w,
      child: Container(
        alignment: Alignment.centerLeft,
        margin: EdgeInsets.only(left: 14.w),
        child: TabBar(
          controller: controller.tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: selectedStyle,
          unselectedLabelStyle: unselectedStyle,
          indicatorColor: indicatorColor,
          dividerHeight: 0,
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 24.w),
          indicator: EasyFixedIndicator(
            color: indicatorColor,
            width: 20.w,
            height: 3.w,
          ),
          tabs: [
            const Tab(text: '推荐'),
            const Tab(text: '闲聊骚'),
            const Tab(text: '小说'),
            _buildLiveTab(),
            const Tab(text: '精选写真'),
          ],
        ),
      ),
    );
  }

  _buildLiveTab() {
    return Tab(
      child: Obx(() {
        return Image.asset(
          controller.selectedIndex.value == 3
              ? AppImagePath.community_live
              : AppImagePath.community_live_no,
          width: 71.w,
          height: 24.w,
        );
      }),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: [
        CommunityRecommendPage(), // 推荐页
        CommunityChatPage(), // 闲聊骚
        const FictionListModule(),
        const LivePage(),
        CommunityPicturePage().keepAlive, // 精选写真
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
