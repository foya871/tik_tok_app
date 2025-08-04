import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/routes/routes.dart';

import 'controller.dart';

class CheckoutCounterPage extends GetView<CheckoutCounterController> {
  const CheckoutCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: controller.tabs.length,
        initialIndex: controller.currentIndex,
        child: Scaffold(
          appBar: AppBar(
            actions: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.bills);
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    "明细",
                    style: TextStyle(
                      fontSize: 14.w,
                      color: const Color(0xffffffff).withValues(alpha: 0.6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
            // titleSpacing: 0,
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(1.h),
              child: Container(
                width: double.infinity,
                height: 1.h,
                color: const Color(0xffffffff).withValues(alpha: .5),
              ),
            ),
            titleSpacing: 0,
            // elevation: 1,
            title: TabBar(
              dividerHeight: 0,
              unselectedLabelStyle: TextStyle(
                color: const Color(0xffffffff).withValues(alpha: .5),
                fontSize: 17.w,
              ),
              labelStyle: TextStyle(
                  fontSize: 17.w,
                  color: const Color(0xffffffff),
                  fontWeight: FontWeight.w600),
              indicator: BoxDecoration(
                color: const Color(0xfff50b4c),
                borderRadius: BorderRadius.circular(10.r),
              ),
              indicatorPadding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                bottom: 1.w,
                top: 35.h,
              ),
              labelPadding: EdgeInsets.only(
                left: 0.w,
                right: 0.w,
              ),
              tabs: controller.tabs.map((e) => Tab(text: e.$1)).toList(),
            ),
          ),
          body: TabBarView(
            children: controller.tabs.map((e) => e.$2).toList(),
          ),
        ),
      ),
    );
  }
}
