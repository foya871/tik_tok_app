import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/mine_works/details/my_works_community_detail_child_page.dart';

import '../../../../components/customize_alert.dart';
import '../../../../http/service/api_service.dart';
import 'my_works_detail_video_child_page.dart';

class MyWorksCommunityDetailPage extends StatefulWidget {
  const MyWorksCommunityDetailPage({super.key});

  @override
  State<StatefulWidget> createState() => _MyCollectionPage();
}

class _MyCollectionPage extends State<MyWorksCommunityDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final List<String> tabs = ['已成功', '审核中', '失败'];

  Future<bool> delWorks() async {
    try {
      await httpInstance.post(url: "community/dynamic/del");
      return true;
    } catch (_) {
      return false;
    }
  }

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
        title: const Text('帖子详情'),
        actions: [
          Visibility(
              visible: tabController.index == 2,
              child: TextView(
                text: "删除",
                fontSize: 14.w,
                color: COLOR.white_60,
              ).marginRight(12.w).onTap(() {
                customizeAlert(Get.context!,
                    topTitle: '温馨提示',
                    title: '确认全部删除失败作品',
                    submit: '确定', okAction: () async {
                  delWorks();
                });
              })),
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
                      MyWorksCommunityDetailChildPage(status: 2).keepAlive,
                      MyWorksCommunityDetailChildPage(status: 1).keepAlive,
                      MyWorksCommunityDetailChildPage(status: 3).keepAlive,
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
