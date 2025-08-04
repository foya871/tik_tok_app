import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/rich_text_view.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/mine/earings_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../utils/color.dart';
import 'my_earnings_page_controller.dart';

class MyEarningsPage extends GetView<MyEarningsPageController> {
  const MyEarningsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBar(
        title: const Text('我的收益'),
        backgroundColor: COLOR.color_161616,
        actions: [
          TextView(
            text: "筛选",
            fontSize: 14.w,
            color: COLOR.color_999999,
          ).onOpaqueTap(() {
            _showDatePicker();
          }),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          _buildHeadInfoView().sliver,
          10.verticalSpace.sliver,
          TextView(
            text: "温馨提示：\n由于官方需要一定时间结算用户收益，所以用户部分收益会处于暂时冻结状态，冻结结束方可提现。",
            fontSize: 12.w,
            color: COLOR.color_999999,
          ).sliver,
          20.verticalSpace.sliver,
          SliverAppBar(
            backgroundColor: COLOR.color_161616,
            automaticallyImplyLeading: false,
            pinned: true,
            title: TabBar(
              controller: controller.tabController,
              tabs: controller.tabs,
              dividerHeight: 0,
              indicator: EasyFixedIndicator(height: 0.w),
              labelColor: COLOR.white,
              unselectedLabelColor: COLOR.color_999999,
              labelStyle:
                  TextStyle(fontSize: 15.w, fontWeight: FontWeight.w500),
              unselectedLabelStyle: TextStyle(fontSize: 15.w),
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: controller.tabController,
        children: controller.tabs
            .asMap()
            .entries
            .map((e) => _buildContentView(e.key + 1))
            .toList(),
      ),
    ).marginSymmetric(horizontal: 14.w, vertical: 10.w);
  }

  Widget _buildHeadInfoView() {
    return AppBgView(
      radius: 6.w,
      backgroundColor: COLOR.color_222222,
      padding:
          EdgeInsets.only(left: 10.w, right: 10.w, top: 28.w, bottom: 32.w),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: ['本月业绩', '本月收益', '本月直推人数']
                .map((e) => Expanded(
                        child: TextView(
                      text: e,
                      fontSize: 12.w,
                      color: COLOR.color_999999,
                    ).center))
                .toList(),
          ),
          10.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [100, 200, 300]
                .map((e) => Expanded(
                        child: TextView(
                      text: Utils.numFmt(e),
                      fontSize: 22.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w600,
                    ).center))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildContentView(int tabIndex) {
    return EasyRefresh(
      controller: EasyRefreshController(),
      refreshOnStart: true,
      onRefresh: () =>
          controller.getHttpDatas(isRefresh: true, tabIndex: tabIndex),
      onLoad: () =>
          controller.getHttpDatas(isRefresh: false, tabIndex: tabIndex),
      child: PagedListView.separated(
          pagingController: controller.pagingControllers[tabIndex]!,
          builderDelegate: PagedChildBuilderDelegate<EaringsModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return _buildItemView(value);
            },
          ),
          separatorBuilder: (context, index) => 10.verticalSpace),
    );
  }

  _buildItemView(EaringsModel item) {
    return AppBgView(
      radius: 6.w,
      backgroundColor: COLOR.color_222222,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.w),
      onTap: () => Get.toNamed(Routes.myEarningDetails, arguments: {
        'tabIndex': controller.tabController.index,
        'id': item.id ?? 0,
      }),
      child: Row(
        children: [
          ImageView(
            src: item.image ?? AppImagePath.app_default_avatar,
            width: 60.w,
            height: 60.w,
            borderRadius: BorderRadius.circular(4.w),
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: item.desc ?? "",
                  fontSize: 13.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w500,
                ),
                5.verticalSpace,
                TextView(
                  text: Utils.dateFmt(item.createdAt ?? ""),
                  fontSize: 12.w,
                  color: COLOR.color_999999,
                ),
                5.verticalSpace,
                RichTextView(
                  text: "总收益：${item.gold ?? 0}金币",
                  specifyTexts: ['${item.gold ?? 0}金币'],
                  style: TextStyle(fontSize: 12.w, color: COLOR.color_999999),
                  highlightStyle: TextStyle(
                    fontSize: 12.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          TextView(
            text: "查看详情 >",
            fontSize: 12.w,
            color: COLOR.color_999999,
          ),
        ],
      ),
    );
  }

  _showDatePicker() {
    Get.bottomSheet(
      isScrollControlled: true,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBgView(
            backgroundColor: COLOR.color_262626,
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.w),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.w),
              topRight: Radius.circular(16.w),
            ),
            child: Column(
              children: [
                ///title
                SizedBox(
                  height: 24.w,
                  child: Stack(
                    children: [
                      Center(
                        child: TextView(
                          text: "选择日期",
                          fontSize: 16.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: Icon(
                          Icons.close,
                          color: COLOR.white,
                          size: 24.w,
                        ).onOpaqueTap(() {
                          Get.back();
                        }),
                      ),
                    ],
                  ),
                ),
                40.verticalSpace,

                /// 日期
                SizedBox(
                  height: 200.w,
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle:
                            TextStyle(color: COLOR.white, fontSize: 20.w),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.monthYear,
                      initialDateTime: DateTime.now(),
                      dateOrder: DatePickerDateOrder.ymd,
                      onDateTimeChanged: (DateTime newDateTime) {
                        controller.selectedDate[
                            controller.tabController.index + 1] = newDateTime;
                      },
                    ),
                  ),
                ),

                /// 确定
                40.verticalSpace,
                AppBgView(
                  height: 40.w,
                  radius: 6.w,
                  backgroundColor: COLOR.color_ff004e,
                  text: "确定",
                  textSize: 16.w,
                  textColor: COLOR.white,
                  margin: EdgeInsets.symmetric(horizontal: 14.w),
                  onTap: () {
                    Get.back();
                    controller.getHttpDatas(
                        isRefresh: true,
                        tabIndex: controller.tabController.index + 1);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
