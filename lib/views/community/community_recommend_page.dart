import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/modules/specials/module.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/community_district_button_view.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/community/list/community_list_page.dart';
import 'package:tik_tok_app/views/community/topic/topic_more_page.dart';
import 'package:tik_tok_app/views/community/widget/horizontal_marquee.dart';

class CommunityRecommendPage extends StatelessWidget {
  CommunityRecommendPage({super.key});

  final controller = Get.find<CommunityPageController>();
  final _isRefreshing = false.obs;
  final _pullDistance = 0.0.obs;

  // 存储列表页面实例
  final List<CommunityListPage> _listPages = [
    const CommunityListPage(dataType: 1, loadType: 2),
    const CommunityListPage(dataType: 2, loadType: 1),
    const CommunityListPage(dataType: 3, loadType: 3),
    const CommunityListPage(dataType: 4, loadType: 4),
  ];

  Future<void> _onRefresh() async {
    if (_isRefreshing.value) return;
    _isRefreshing.value = true;
    try {
      // 刷新当前页面的数据
      await controller.getAnnouncement();
      await controller.getHotTopic();

      // 刷新当前列表
      final currentIndex = controller.tabIndex.value;
      final listPage = _listPages[currentIndex];
      controller.refreshCurrentList(listPage.dataType, listPage.loadType ?? 0);
    } finally {
      _isRefreshing.value = false;
      _pullDistance.value = 0;
    }
  }

  _buildAd() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
      child: const SpecialsModule(),
    ).sliver;
  }

  _buildDistrict() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        CommunityDistrictButtonView(
          type: 1,
        ),
        CommunityDistrictButtonView(
          type: 2,
        ),
        CommunityDistrictButtonView(
          type: 3,
        ),
        CommunityDistrictButtonView(
          type: 4,
        ),
      ],
    ).marginOnly(left: 14.w, top: 10.w, right: 14.w).sliver;
  }

  _buildAnnouncement() {
    return Obx(() {
      return controller.announcement.value.content!.isNotEmpty
          ? Container(
              width: double.infinity,
              height: 24.w,
              decoration: BoxDecoration(
                color: COLOR.white_10,
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Row(
                children: <Widget>[
                  Image.asset(
                    AppImagePath.community_notice,
                    width: 15.w,
                    height: 15.w,
                  ),
                  Expanded(
                    child: HorizontalMarquee(
                      model: controller.announcement.value,
                      onTap: (item) {},
                    ),
                  ),
                ],
              ).marginOnly(left: 10.w, right: 10.w),
            ).marginOnly(left: 14.w, top: 16.w, right: 14.w).sliver
          : const SizedBox.shrink().sliver;
    });
  }

  _buildTopic() {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '热门话题',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: <Widget>[
                Text(
                  '更多',
                  style: TextStyle(
                    color: COLOR.color_999999,
                    fontSize: 13.w,
                  ),
                ),
                Image.asset(
                  AppImagePath.community_arrow_right,
                  width: 14.w,
                  height: 14.w,
                ),
              ],
            ).onOpaqueTap(() {
              Navigator.push(
                Get.context!,
                MaterialPageRoute(
                  builder: (context) => const TopicMorePage(),
                ),
              );
            }),
          ],
        ),
        Obx(() {
          return controller.topics.isNotEmpty
              ? Wrap(
                      spacing: 7.w,
                      runSpacing: 8.w,
                      children: controller.topics.asMap().entries.map((e) {
                        var model = e.value;
                        return Stack(
                          children: <Widget>[
                            ImageView(
                              src: model.logo ?? '',
                              width: 106.w,
                              height: 50.w,
                              borderRadius: Styles.borderRadius.s,
                            ),
                            Positioned(
                              top: 0,
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Image.asset(
                                AppImagePath.community_topic_shadow,
                                width: 106.w,
                                height: 50.w,
                              ),
                            ),
                            Positioned(
                              top: 0,
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Text(
                                      model.name ?? '',
                                      style: TextStyle(
                                        color: COLOR.white,
                                        fontSize: 13.w,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '${model.fakeWatchTimes ?? 0}人浏览',
                                      style: TextStyle(
                                        color: COLOR.white_80,
                                        fontSize: 11.w,
                                      ),
                                    ).marginOnly(top: 1.w),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ).onOpaqueTap(() {
                          Get.toTopicDetail(topicId: model.id ?? '');
                        });
                      }).toList())
                  .marginOnly(top: 10.w)
              : const SizedBox.shrink();
        }),
      ],
    ).marginOnly(left: 14.w, top: 16.w, right: 14.w).sliver;
  }

  _buildTabBar(BuildContext context) {
    final List<String> tags = ['热门', '最新', '图文', '视频'];

    return Obx(() {
      return SizedBox(
        height: 32.w,
        child: Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(left: 14.w),
          child: Theme(
            data: Theme.of(context).copyWith(
              tabBarTheme: const TabBarTheme(
                indicator: BoxDecoration(), // 无需下划线
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent, // 关键点！禁用下划线颜色
                indicatorSize: TabBarIndicatorSize.label,
              ),
            ),
            child: TabBar(
              controller: controller.recommendTabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicator: const BoxDecoration(),
              indicatorPadding: EdgeInsets.zero,
              overlayColor: WidgetStateProperty.all(COLOR.transparent),
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.only(right: 10.w),
              tabs: tags.asMap().entries.map((e) {
                final isSelected = e.key == controller.tabIndex.value;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56.w,
                  height: 26.w,
                  decoration: BoxDecoration(
                    color: isSelected ? COLOR.color_f50d4b : COLOR.white_10,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: isSelected ? COLOR.white : COLOR.white_80,
                        fontSize: isSelected ? 14.w : 13.w,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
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
    }).marginOnly(top: 14.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.recommendTabController,
      children: _listPages.map((page) => page.marginOnly(top: 12.w)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification notification) {
            if (notification is ScrollUpdateNotification) {
              // 判断是否下拉到顶部
              if (notification.metrics.pixels <= 0) {
                if (notification.dragDetails != null) {
                  // 计算下拉距离
                  _pullDistance.value = -notification.metrics.pixels;
                  // 当下拉距离超过阈值时触发刷新
                  if (_pullDistance.value > 50) {
                    _onRefresh();
                  }
                }
              } else if (notification is ScrollEndNotification) {
                // 重置下拉距离
                _pullDistance.value = 0;
              }
            }
            return false;
          },
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return <Widget>[
                _buildAd(),
                _buildDistrict(),
                _buildAnnouncement(),
                _buildTopic(),
                _buildTabBar(context),
              ];
            },
            body: _buildTabBarView(),
          ),
        ),
        Obx(
          () => _isRefreshing.value
              ? Container(
                  height: 50,
                  color: Colors.black.withValues(alpha: 0.5),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : _pullDistance.value > 0
                  ? Container(
                      height: _pullDistance.value,
                      color: Colors.black.withValues(alpha: 0.3),
                      child: Center(
                        child: Transform.rotate(
                          angle: _pullDistance.value * 0.1,
                          child: const Icon(
                            Icons.refresh,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
