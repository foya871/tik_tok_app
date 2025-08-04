import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';
import 'mine_release_list_page.dart';
import 'mine_release_page_controller.dart';

class MineReleasePage extends GetView<MineReleasePageController> {
  const MineReleasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MineReleasePageController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: COLOR.color_161616,
          appBar: _buildAppBar(),
          body: DefaultTabController(
              length: controller.classifyItems.length,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTabBar().paddingLeft(4.w),
                  Expanded(
                    child: _buildTabBarView(),
                  )
                ],
              )),
        );
      },
    );
  }

  _buildAppBar() => const AppBarView(
        titleText: "我的发布",
      );

  Widget _buildTabBar() => SizedBox(
        child: TabBar(
          tabs:
              controller.classifyItems.map((e) => Tab(text: e.title)).toList(),
          dividerHeight: 0,
          isScrollable: true,
          indicator: EasyFixedIndicator(
            color: COLOR.hexColor("#facc00"),
            height: 2.w,
            borderRadius: Styles.borderRadius.all(2.w),
          ),
          tabAlignment: TabAlignment.start,
          labelPadding: EdgeInsets.only(left: 10.w, right: 10.w),
          labelStyle: TextStyle(
              fontSize: 15.w, fontWeight: FontWeight.w600, color: COLOR.white),
          unselectedLabelStyle: TextStyle(
            fontSize: 15.w,
            fontWeight: FontWeight.w400,
            color: COLOR.color_999999,
          ),
        ),
      );

  _buildTabBarView() => TabBarView(
        children: controller.classifyItems.map((v) {
          return MineReleaseListPage(
              classifyId: v.id ?? "", classifyTitle: v.title ?? "");
        }).toList(),
      );
}
