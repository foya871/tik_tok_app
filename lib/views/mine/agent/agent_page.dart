import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/text_view.dart';
import 'agent_page_controller.dart';

class AgentPage extends GetView<AgentPageController> {
  const AgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('代理赚钱'),
        backgroundColor: COLOR.color_161616,
        actions: [
          TextView(
            text: "代理规则",
            fontSize: 14.w,
            color: COLOR.color_FAA100,
          ).onOpaqueTap(() => Get.toNamed(Routes.agentRule)),
          15.horizontalSpace,
        ],
      ),
      backgroundColor: COLOR.color_161616,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: SingleChildScrollView(child: _buildContentView())),
        AppBgView(
          height: 40.w,
          radius: 6.w,
          backgroundColor: COLOR.color_ff004e,
          text: "立即赚钱",
          textSize: 16.w,
          textColor: COLOR.white,
          margin: EdgeInsets.symmetric(horizontal: 14.w),
          onTap: () {},
        ),
        20.verticalSpace,
      ],
    );
  }

  _buildContentView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.verticalSpace,
        _buildTotalRevenueView(),
        22.verticalSpace,
        _buildTitleView("今日收益详情"),
        13.verticalSpace,
        AppBgView(
          radius: 6.w,
          backgroundColor: COLOR.color_222222,
          padding:
              EdgeInsets.only(left: 11.w, right: 11.w, top: 13.w, bottom: 17.w),
          child: Column(
            children: [
              _buildGainTitleView(['一级返利', '二级返利', '三级返利', '四级返利']),
              10.verticalSpace,
              Obx(() => _buildGainValueView([
                    controller.agentData.value.oneInviteUserTotal ?? 0,
                    controller.agentData.value.twoInviteUserTotal ?? 0,
                    controller.agentData.value.threeInviteUserTotal ?? 0,
                    controller.agentData.value.fourInviteUserTotal ?? 0,
                  ])),
              17.verticalSpace,
              Divider(
                color: COLOR.color_333333,
                height: 1.w,
                thickness: 1.w,
              ),
              17.verticalSpace,
              _buildGainTitleView(['今日业绩', '今日收益', '今日直推人数']),
              10.verticalSpace,
              Obx(() => _buildGainValueView([
                    controller.agentData.value.todayPromotePerformanceTotal ??
                        0,
                    controller.agentData.value.todayPromoteBalanceTotal ?? 0,
                    controller.agentData.value.todayPromotePersonNum ?? 0,
                  ])),
            ],
          ),
        ),
        22.verticalSpace,
        _buildTitleView("本月收益详情"),
        13.verticalSpace,
        AppBgView(
          radius: 6.w,
          backgroundColor: COLOR.color_222222,
          padding:
              EdgeInsets.only(left: 11.w, right: 11.w, top: 13.w, bottom: 17.w),
          child: Column(
            children: [
              _buildGainTitleView(['本月业绩', '本月收益', '本月直推人数']),
              10.verticalSpace,
              Obx(() => _buildGainValueView([
                    controller.agentData.value.monthPromotePerformanceTotal ??
                        0,
                    controller.agentData.value.monthPromoteBalanceTotal ?? 0,
                    controller.agentData.value.monthPromotePersonNum ?? 0,
                  ])),
            ],
          ),
        ),
        22.verticalSpace,
        _buildTitleView("总收益详情"),
        13.verticalSpace,
        AppBgView(
          radius: 6.w,
          backgroundColor: COLOR.color_222222,
          padding:
              EdgeInsets.only(left: 11.w, right: 11.w, top: 13.w, bottom: 17.w),
          child: Column(
            children: [
              _buildGainTitleView(['总业绩', '总收益', '总直推人数']),
              10.verticalSpace,
              Obx(() => _buildGainValueView([
                    controller.agentData.value.promotePerformanceTotal ?? 0,
                    controller.agentData.value.promoteBalanceTotal ?? 0,
                    controller.agentData.value.promoteTotalPersonNum ?? 0,
                  ])),
            ],
          ),
        ),
        37.verticalSpace,
      ],
    ).paddingHorizontal(14.w);
  }

  _buildTitleView(String title) {
    return TextView(
      text: title,
      fontSize: 16.w,
      color: COLOR.white,
      fontWeight: FontWeight.w500,
    );
  }

  /// 总业绩、总收益
  _buildTotalRevenueView() {
    return AppBgView(
      radius: 6.w,
      backgroundColor: COLOR.color_222222,
      child: Column(
        children: [
          27.verticalSpace,
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    TextView(
                      text: "总业绩(金币)",
                      fontSize: 12.w,
                      color: COLOR.color_999999,
                    ),
                    10.verticalSpace,
                    Obx(() => TextView(
                          text: Utils.numFmt(controller
                                  .agentData.value.promotePerformanceTotal ??
                              0),
                          fontSize: 24.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
              Container(
                color: COLOR.white,
                width: 1.w,
              ),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    TextView(
                      text: "总收益(金币)",
                      fontSize: 12.w,
                      color: COLOR.color_999999,
                    ),
                    10.verticalSpace,
                    Obx(() => TextView(
                          text: Utils.numFmt(
                              controller.agentData.value.promoteBalanceTotal ??
                                  0),
                          fontSize: 24.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
            ],
          ),
          15.verticalSpace,
          AppBgView(
            width: 76.w,
            height: 40.w,
            radius: 6.w,
            backgroundColor: COLOR.color_ff004e,
            text: "提现",
            textSize: 16.w,
            textColor: COLOR.white,
            margin: EdgeInsets.symmetric(horizontal: 14.w),
            onTap: () => Get.toNamed(Routes.withdraw),
          ),
          15.verticalSpace,
        ],
      ),
    );
  }

  /// 今日收益详情、本月收益详情、总收益详情 标题
  _buildGainTitleView(List<String> title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: title
          .map((e) => Expanded(
                  child: TextView(
                text: e,
                fontSize: 12.w,
                color: COLOR.color_999999,
              ).center))
          .toList(),
    );
  }

  /// 今日收益详情、本月收益详情、总收益详情 数据
  _buildGainValueView(List<int> value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: value
          .map((e) => Expanded(
                  child: TextView(
                text: Utils.numFmt(e),
                fontSize: 16.w,
                color: COLOR.white,
              ).center))
          .toList(),
    );
  }
}
