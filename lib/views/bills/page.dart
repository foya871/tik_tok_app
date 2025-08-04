import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'controller.dart';

class BillsPage extends GetView<BillsController> {
  const BillsPage({super.key});

  AppBar _buildTabBar() {
    return AppBar(
      title: const Text("明细"),
      elevation: 1,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(46 + 21.h),
        child: Container(
          color: const Color(0xff161824),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 1.h,
                color: const Color(0xffffffff).withValues(alpha: .5),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  dividerHeight: 0,
                  unselectedLabelStyle: TextStyle(
                    color: const Color(0xffffffff),
                    fontSize: 13.w,
                    // backgroundColor: Colors.amberAccent,
                  ),
                  labelStyle: TextStyle(
                      fontSize: 13.w,
                      color: const Color(0xffffffff),
                      fontWeight: FontWeight.w600),
                  indicator: BoxDecoration(
                    color: const Color(0xfff50b4c),
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                  indicatorPadding: EdgeInsets.only(
                    left: -10.w,
                    right: -10.w,
                  ),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelPadding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    top: 0,
                    bottom: 0,
                  ),
                  tabs: controller.bills.map((e) => Tab(text: e.$1)).toList(),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: controller.bills.length,
        child: Scaffold(
          appBar: _buildTabBar(),
          body: TabBarView(
            children: controller.bills.map((e) => e.$2).toList(),
          ),
        ),
      ),
    );
  }
}
