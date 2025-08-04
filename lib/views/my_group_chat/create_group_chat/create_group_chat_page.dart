import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/my_group_chat/create_group_chat/create_group_chat_controller.dart';

class CreateGroupChat extends GetView<CreateGroupChatController> {
  const CreateGroupChat({super.key});

  _buildGoldNotEnoughGialog() {
    final userService = Get.find<UserService>();
    final balance = userService.assets.gold ?? 0;
    return BaseConfirmDialog(
      titleText: "金币余额不足",
      descWidget: TextView(
        text: "金币余额:$balance",
        color: COLOR.color_666666,
        fontSize: 15,
      ).paddingBottom(16.w),
      cancelText: "取消",
      cancelBorderRadius: BorderRadius.circular(8.w),
      confirmText: "立即充值",
      confirmBorderRadius: BorderRadius.circular(8.w),
      onConfirm: () {
        Get.toWallet(
          fromPosition: Jump2VipPageReportFromPositionTypeEnum.myGroupChat,
        );
      },
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "创建群聊"),
        bottom: PreferredSize(
          preferredSize: const Size(0, 0),
          child: Divider(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          TextView(
            text: "设置群头像",
            color: Colors.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
          10.verticalSpace,
          Obx(() => controller.logoPath.value.isEmpty
              ? AppBgView(
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(5.w),
                  height: 187.w,
                  child: ImageView(
                    src: AppImagePath.icons_group_chat_logo,
                    width: 34.w,
                    height: 34.w,
                  ),
                  onTap: () {
                    controller.uploadImg();
                  },
                )
              : ImageView(
                  src: controller.logoPath.value,
                  width: double.infinity,
                  height: 187.w,
                  borderRadius: BorderRadius.circular(5.w),
                )),
          20.verticalSpace,
          TextView(
            text: "设置群名称",
            color: Colors.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
          10.w.verticalSpace,
          Container(
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(5.w)),
            child: TextField(
              controller: controller.inputController,
              style: TextStyle(fontSize: 13.w, color: Colors.white),
              decoration: InputDecoration(
                fillColor: Colors.white.withValues(alpha: 0.1),
                border: InputBorder.none,
                hintText: '请输入群名称(最多8个字）',
                hintStyle: TextStyle(color: COLOR.color_999999, fontSize: 13.w),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
              ),
            ),
          ),
          const Spacer(),
          EasyButton(
            "500金币创建",
            backgroundColor: COLOR.color_f50d4b,
            textStyle: TextStyle(
                color: Colors.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500),
            borderRadius: BorderRadius.circular(6.w),
            width: 328.w,
            height: 40.w,
            onTap: () {
              final result = controller.createByGold();
              if (!result) {
                _buildGoldNotEnoughGialog();
              }
            },
          ),
          12.verticalSpace,
          Align(
            alignment: Alignment.center,
            child: TextView(
              text: "会员免费创建",
              color: COLOR.color_FACC00,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ).onOpaqueTap(() {
            controller.createByVIP();
          }),
          22.verticalSpace,
          Get.mediaQuery.padding.bottom.verticalSpace
        ],
      ).paddingHorizontal(14.w),
    );
  }
}
