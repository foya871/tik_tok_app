import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_community_page.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_video_page.dart';

class MyWorksPage extends StatefulWidget {
  const MyWorksPage({super.key});

  @override
  State<StatefulWidget> createState() => _MyCollectionPage();
}

class _MyCollectionPage extends State<MyWorksPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final List<String> tabs = ['视频', '帖子'];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    super.dispose();
    tabController.removeListener(_handleTabChange);
    tabController.dispose();
  }

  void _handleTabChange() {
    if (tabController.indexIsChanging) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: const Text('我的作品'),
        actions: [
          TextView(
            text: "详情",
            fontSize: 14.w,
            color: COLOR.white_60,
          ).marginRight(12.w).onTap(() {
            if (tabController.index == 1) {
              Get.toNamed(Routes.myworkscommunitydetailpage);
            } else {
              Get.toNamed(Routes.myworksvideodetailpage);
            }
          }),
        ],
      ),
      body: _buildBodyView(context),
    );
  }

  _buildBodyView(BuildContext context) {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
          child: Column(
            children: [
              _buildTabBar(context),
              Expanded(
                child: TabBarView(
                    controller: tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      const MyWorksVideoPage().keepAlive,
                      const MyWorksCommunityPage().keepAlive,
                    ]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar(BuildContext context) {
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
            controller: tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicator: const BoxDecoration(),
            indicatorPadding: EdgeInsets.zero,
            overlayColor: MaterialStateProperty.all(COLOR.transparent),
            padding: EdgeInsets.zero,
            labelPadding: EdgeInsets.only(right: 10.w),
            onTap: (index) {
              tabController.animateTo(index);
            },
            tabs: tabs.asMap().entries.map((e) {
              final isSelected = e.key == tabController.index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 62.w,
                height: 28.w,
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
    ).marginOnly(top: 14.w);
  }
}
