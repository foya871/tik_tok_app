import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

import 'controller.dart';
import 'widgets/exchange_list_by_type.dart';

class GoldCoinExchangeModule extends GetView<GoldCoinExchangeController> {
  const GoldCoinExchangeModule({super.key});

  _buildBalanceInfoView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: const Color(0xffffffff).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          10.verticalSpace,
          Text(
            "我的余额",
            style: TextStyle(
              fontSize: 15.w,
              color: const Color(0xffffffff),
            ),
          ),
          10.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Image.asset(
                AppImagePath.icons_gold,
                width: 24.w,
              ),
              5.horizontalSpace,
              Obx(() => Text('${controller.gold ?? 0}',
                  style: TextStyle(
                    color: const Color(0xffffffff),
                    fontSize: 36.w,
                    fontWeight: FontWeight.bold,
                  ))),
              const Spacer(),
            ],
          ),
          20.verticalSpace,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        10.verticalSpace,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: _buildBalanceInfoView(),
        ),
        10.verticalSpace,
        Expanded(
          child: DefaultTabController(
            length: 4,
            child: Scaffold(
              appBar: AppBar(
                leading: null,
                automaticallyImplyLeading: false,
                actions: const [],
                titleSpacing: 0,
                toolbarHeight: 32.w,
                title: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    dividerHeight: 0,
                    labelPadding: EdgeInsets.symmetric(horizontal: 6.w),
                    unselectedLabelStyle: TextStyle(
                        color: const Color(0xffffffff).withValues(alpha: 0.8),
                        fontSize: 14.w),
                    labelStyle: TextStyle(
                        color: const Color(0xffffffff), fontSize: 14.w),
                    // indicatorPadding:
                    //     EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    indicator: BoxDecoration(
                      color: const Color(0xffF50D4B),
                      borderRadius: BorderRadius.all(Radius.circular(6.w)),
                    ),
                    indicatorSize: TabBarIndicatorSize.label,
                    // tabAlignment: TabAlignment.start,
                    tabs: controller.tabList
                        .map((e) => Tab(
                            height: 32.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 14.w),
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color(0xffffffff)
                                    .withValues(alpha: 0.1),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(6.w)),
                              ),
                              child: Text(e.$1),
                            )))
                        .toList(),
                  ),
                ),
              ),
              body: TabBarView(
                children: controller.tabList
                    .map((e) => ExchangeListByType(type: e.$2))
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
