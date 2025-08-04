import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/rich_text_view.dart';
import '../../../utils/color.dart';
import 'withdraw_tab_child_page_controller.dart';

class WithdrawTabChildPage extends StatefulWidget {
  const WithdrawTabChildPage({super.key});

  @override
  State<WithdrawTabChildPage> createState() => _WithdrawTabChildPageState();
}

class _WithdrawTabChildPageState extends State<WithdrawTabChildPage> {
  final controller = Get.find<WithdrawTabChildPageController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: _buildBodyView(),
        )),
        AppBgView(
          height: 40.w,
          radius: 6.w,
          backgroundColor: COLOR.color_ff004e,
          text: "确认提现",
          textSize: 16.w,
          textColor: COLOR.white,
          margin: EdgeInsets.symmetric(horizontal: 14.w),
          onTap: () {},
        ),
        30.verticalSpace,
      ],
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        22.verticalSpace,
        TextView(
          text: controller.tabName == "USDT" ? "地址" : "姓名",
          fontSize: 14.w,
          color: COLOR.white,
        ),
        10.verticalSpace,
        _buildTextField(
          controller.tabName == "USDT" ? "长按粘贴地址" : "请输入姓名",
          controller.nameController,
          true,
          height: controller.tabName == "USDT" ? 64.w : null,
          maxLines: controller.tabName == "USDT" ? 2 : 1,
        ),
        22.verticalSpace,
        TextView(
          text: controller.tabName == "USDT" ? "主网络" : "账号",
          fontSize: 14.w,
          color: COLOR.white,
        ),
        10.verticalSpace,
        _buildTextField("请输入账号", controller.accountController, false),
        22.verticalSpace,
        Row(
          children: [
            TextView(text: "提现金额", fontSize: 14.w, color: COLOR.white),
            const Spacer(),
            TextView(text: "全部提现", fontSize: 14.w, color: COLOR.color_FACC00)
                .onOpaqueTap(() {
              controller.amountController.text =
                  "${controller.userService.assets.bala ?? 0}";
            }),
          ],
        ),
        10.verticalSpace,
        _buildTextField("¥ 0", controller.amountController, true),
        12.verticalSpace,
        Row(
          children: [
            RichTextView(
              text: "余额：${controller.userService.assets.gold ?? 0}",
              specifyTexts: ["${controller.userService.assets.gold ?? 0}"],
              style: TextStyle(color: COLOR.color_999999, fontSize: 12.w),
              highlightStyle:
                  TextStyle(color: COLOR.color_FACC00, fontSize: 14.w),
            ),
            const Spacer(),
            Obx(() => RichTextView(
                  text:
                      "满${controller.config.value.minQuota ?? 0}可提现，最高额度${controller.config.value.maxQuota ?? 0}",
                  specifyTexts: [
                    "${controller.config.value.minQuota ?? 0}",
                    "${controller.config.value.maxQuota ?? 0}"
                  ],
                  style: TextStyle(color: COLOR.color_999999, fontSize: 12.w),
                  highlightStyle:
                      TextStyle(color: COLOR.color_FACC00, fontSize: 12.w),
                )),
          ],
        ),
        20.verticalSpace,
        //温馨提示
        20.verticalSpace,
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.tips.length,
          itemBuilder: (context, index) {
            final item = controller.tips[index];
            return TextView(
                text: item, fontSize: 12.w, color: COLOR.color_999999);
          },
        ),
      ],
    ).marginHorizontal(12.w);
  }

  _buildTextField(
      String hintText, TextEditingController controller, bool enabled,
      {double? height, int? maxLines}) {
    return Container(
      height: height ?? 44.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: COLOR.color_222222,
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: TextField(
        controller: controller,
        enabled: enabled,
        style: TextStyle(fontSize: 14.w, color: COLOR.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_666666),
          border: InputBorder.none,
        ),
        maxLines: maxLines ?? 1,
      ),
    );
  }
}
