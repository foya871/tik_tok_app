/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-02-21 22:36:01
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-03-02 09:37:20
 * @FilePath: /tik_tok_app/lib/views/mine/mine_record/record_page_tab.dart
 * @Description: 
 * Copyright (c) 2025 by ${git_name} email: ${git_email}, All Rights Reserved.
 */

import 'package:tik_tok_app/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_mine_record_page.dart';

class BuyRecordTabPage extends StatelessWidget {
  BuyRecordTabPage({super.key});
  final List tabs = [
    '短视频',
    '长视频',
    '合集',
    '商品',
    '帖子',
  ];

  Widget initList(String v) {
    return BuyMineRecordPage(
      title: v,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: TabBarView(
          children: tabs.map((v) {
            return initList(v);
          }).toList(),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text("我的购买",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          )),
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              labelStyle: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
              indicatorColor: const Color(0xFFF6C900),
              unselectedLabelStyle: TextStyle(
                color: const Color(0xFF666665),
                fontSize: 14.sp,
              ),
              dividerColor: Colors.transparent,
              indicatorPadding: EdgeInsets.only(bottom: 6.w),
              tabs: tabs.map((v) => Tab(text: v)).toList())),
    );
  }
}
