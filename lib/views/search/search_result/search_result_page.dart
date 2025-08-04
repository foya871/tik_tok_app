import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/search/search_result/search_result_page_controller.dart';
import 'package:tik_tok_app/views/search/widgets/fiction_result.dart';
import 'package:tik_tok_app/views/search/widgets/picture_result.dart';

import '../../../assets/app_color.dart';
import '../../../components/tab_bar_indicator/tab_indicator.dart';
import '../comon_header.dart';
import '../widgets/chit_chat_result.dart';
import '../widgets/comics_result.dart';
import '../widgets/dynamic_result.dart';
import '../widgets/video_result_page.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          color: AppColor.white,
          size: 15.r,
        ).onTap(() => Get.back()),
        titleSpacing: 0,
        title: SearchViewCommonHeader(
          editingController: controller.searchTextController,
          onSearch: controller.resetSearchKeyWord,
        ),
      ),
      body: Column(
        children: [
          _buildTabBar(),
          5.verticalSpace,
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                ///搜索类型：1-短视频，2-长视频，3-博主，4-商品，5-帖子
                Obx(() => VideoResultPage(
                      keyWord: controller.keyWord.value,
                      isShortVideo: true,
                    )),
                Obx(() => VideoResultPage(
                      keyWord: controller.keyWord.value,
                      isShortVideo: false,
                    )),
                Obx(() => DynamicResult(keyWord: controller.keyWord.value)),
                Obx(() => ChitChatResult(keyWord: controller.keyWord.value)),
                Obx(() => FictionResult(keyWord: controller.keyWord.value)),
                Obx(() => ComicsResult(keyWord: controller.keyWord.value)),
                Obx(() => PictureResult(keyWord: controller.keyWord.value)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      controller: controller.tabController,
      tabs: controller.tabs,
      isScrollable: true,
      indicatorSize: TabBarIndicatorSize.label,
      tabAlignment: TabAlignment.start,
      dividerColor: AppColor.color_222222,
      labelStyle: TextStyle(fontSize: 15.sp),
      unselectedLabelStyle: TextStyle(fontSize: 15.sp),
      labelColor: AppColor.white,
      unselectedLabelColor: AppColor.white.withValues(alpha: 0.5),
      labelPadding: EdgeInsets.symmetric(horizontal: 5.w),
      indicatorPadding: EdgeInsets.symmetric(horizontal: 5.w),
      indicator: TabIndicator(
          borderSide: const BorderSide(color: Color(0xfffacc00), width: 2),
          indicatorWidth: 18.w),
    );
  }
}
