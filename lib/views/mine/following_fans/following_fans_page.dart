import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'tab_following_fans_view.dart';

class FollowingFansPage extends StatefulWidget {
  const FollowingFansPage({super.key});

  @override
  State<FollowingFansPage> createState() => _FollowingFansPageState();
}

class _FollowingFansPageState extends State<FollowingFansPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: '关注'),
    Tab(text: '粉丝'),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        shadowColor: Colors.transparent,
        title: TabBar(
          controller: tabController,
          tabs: tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.center,
          labelColor: COLOR.color_ff3c4d,
          labelStyle: TextStyle(fontSize: 18.w),
          unselectedLabelColor: COLOR.color_8e8e93,
          unselectedLabelStyle: TextStyle(fontSize: 18.w),
          indicator: EasyFixedIndicator(
            color: COLOR.color_ff3c4d,
            width: 7.w,
            height: 2.w,
          ),
          indicatorPadding: EdgeInsets.only(bottom: 5.w),
          dividerHeight: 0,
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          const TabFollowingFansView(type: 1).keepAlive,
          const TabFollowingFansView(type: 2).keepAlive,
        ],
      ),
    );
  }

  @override
  dispose() {
    tabController.dispose();
    super.dispose();
  }
}
