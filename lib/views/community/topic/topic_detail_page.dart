import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/community/list/community_list_page.dart';
import 'package:tik_tok_app/views/community/topic/topic_detail_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TopicDetailPage extends GetView<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        title: Obx(
          () => Text(
            '#${controller.topic.value.name}',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 17.w,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
      );

  _buildInfo() {
    return Obx(() {
      return Row(
        children: <Widget>[
          Text(
            '${Utils.numFmt(controller.topic.value.fakeWatchTimes ?? 0)}人浏览过',
            style: TextStyle(
              color: COLOR.white_50,
              fontSize: 13.w,
            ),
          ),
          Text(
            '${Utils.numFmt(controller.topic.value.fakeLikeNum ?? 0)}人进行收藏',
            style: TextStyle(
              color: COLOR.white_50,
              fontSize: 13.w,
            ),
          ).marginOnly(left: 17.w),
        ],
      ).marginOnly(left: 14.w, top: 12.w);
    });
  }

  _buildTabBar(BuildContext context) {
    final List<String> tags = ['最新', '热门', '图文', '视频'];

    return Obx(() {
      return SizedBox(
        height: 28.w,
        child: Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(left: 14.w),
          child: Theme(
            data: Theme.of(context).copyWith(
              tabBarTheme: const TabBarTheme(
                indicator: BoxDecoration(),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.label,
              ),
            ),
            child: TabBar(
              controller: controller.tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicator: const BoxDecoration(),
              indicatorPadding: EdgeInsets.zero,
              overlayColor: WidgetStateProperty.all(COLOR.transparent),
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.only(right: 7.w),
              tabs: tags.asMap().entries.map((e) {
                final isSelected = e.key == controller.tabIndex.value;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 78.w,
                  height: 28.w,
                  decoration: BoxDecoration(
                    color: isSelected ? COLOR.color_f50d4b : COLOR.white_10,
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: isSelected ? COLOR.white : COLOR.white_80,
                        fontSize: 13.w,
                        fontWeight:
                            isSelected ? FontWeight.w500 : FontWeight.w400,
                      ),
                      child: Text(e.value),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      );
    }).marginOnly(top: 10.w);
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        CommunityListPage(
          dataType: 5,
          loadType: 1,
          topicId: controller.topicId.value,
        ).marginOnly(top: 20.w),
        CommunityListPage(
          dataType: 6,
          loadType: 2,
          topicId: controller.topicId.value,
        ).marginOnly(top: 20.w),
        CommunityListPage(
          dataType: 7,
          loadType: 3,
          topicId: controller.topicId.value,
        ).marginOnly(top: 20.w),
        CommunityListPage(
          dataType: 8,
          loadType: 4,
          topicId: controller.topicId.value,
        ).marginOnly(top: 20.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          Divider(
            color: COLOR.color_19ffffff,
            thickness: 1.w,
            height: 0.w,
          ),
          _buildInfo(),
          _buildTabBar(context),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
