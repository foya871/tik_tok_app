import 'package:flutter/material.dart';
import 'package:tik_tok_app/utils/app_utils.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/views/nakedChat/detail/naked_chat_detail_controller.dart';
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
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/nakedChat/views/contact_input_dialog.dart';

class NakedChatDetailPage extends GetView<NakedChatDetailController> {
  const NakedChatDetailPage({super.key});
  Widget _buildTopImageInfoView() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        _buildImageViews(),
        Positioned(
          right: 10.w,
          bottom: 15.w,
          child: AppBgView(
            height: 20.w,
            backgroundColor: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20.w / 2),
            child: TextView(
              text:
                  "${controller.imageIndex.value + 1}/${controller.user.value!.bgImgs!.length}",
            ).paddingHorizontal(13.w),
          ),
        )
      ],
    );
  }

  Widget _buildImageViews() {
    return SizedBox(
      height: 398.w,
      child: PageView(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.imageIndex.value = index;
        },
        children: controller.user.value!.bgImgs!.map((img) {
          return Stack(alignment: Alignment.center, children: [
            ImageView(
              width: double.infinity,
              height: double.infinity,
              src: img.url ?? "",
              fit: BoxFit.cover,
            ),
            if (img.type == 1)
              ImageView(
                src: AppImagePath.icons_play_white,
                width: 50.w,
                height: 50.w,
              )
          ]).onOpaqueTap(() {
            if (img.type == 1) {
              // TODO: 跳转视频播放
            }
          });
        }).toList(),
      ),
    );
  }

  Widget _buildUserInfoView() {
    return SizedBox(
      height: 22.w,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildUserInfoItem("年龄${controller.user.value!.age ?? 0}",
              COLOR.white.withValues(alpha: 0.1)),
          if (controller.user.value!.heightNum != null)
            _buildUserInfoItem("身高${controller.user.value!.heightNum ?? 0}",
                COLOR.white.withValues(alpha: 0.1)),
          if (controller.user.value!.bust != null &&
              controller.user.value!.bust!.isNotEmpty)
            _buildUserInfoItem(
                controller.user.value!.bust!, COLOR.color_222222),
        ],
      ),
    );
  }

  _buildUserInfoItem(String text, Color backgroundColor) {
    return AppBgView(
      backgroundColor: backgroundColor,
      text: text,
      textColor: Colors.white.withValues(alpha: 0.8),
      borderRadius: BorderRadius.circular(22.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
    ).paddingRight(6.w);
  }

  _buildTipView() {
    return AppBgView(
      height: 58.w,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      child: Row(
        children: [
          14.horizontalSpace,
          ImageView(
            src: AppImagePath.meet_meet_tip,
            height: 35.w,
          ),
          6.horizontalSpace,
          Expanded(
            child: TextView(
              text: "约炮消费，谨记“先服务后给钱”的原则，先给钱被骗，平台概不负责！",
              color: Colors.white,
              fontSize: 12.w,
            ),
          ),
          8.horizontalSpace
        ],
      ),
    );
  }

  Widget _buildServiceInfoView() {
    final price = controller.user.value!.price == null
        ? ""
        : "${controller.user.value!.price}/${controller.user.value!.serviceTime}";
    final nightPrice = controller.user.value!.nightPrice == null
        ? ""
        : "${controller.user.value!.nightPrice}/包夜";
    final monthPrice = controller.user.value!.monthPrice == null
        ? ""
        : "${controller.user.value!.monthPrice}/包月";

    return AppBgView(
      padding: EdgeInsets.fromLTRB(10.w, 20.w, 10.w, 16.w),
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8.w),
      child: Column(
        children: [
          _buildServiceInfoItemView(
              "所在地区：", controller.user.value?.cityName ?? ""),
          14.verticalSpace,
          _buildServiceInfoItemView("消费情况：", "$price $nightPrice $monthPrice"),
          14.verticalSpace,
          _buildServiceInfoItemView("消费形式：", "到店、空降、上门"),
          14.verticalSpace,
          _buildServiceInfoItemView(
              "服务项目：", "${controller.user.value!.serviceTags?.join(",")}"),
          14.verticalSpace,
          _buildServiceInfoItemView(
              "服务时间：", controller.user.value?.serviceTime ?? ""),
          14.verticalSpace,
          _buildServiceInfoItemView("服务详情：", "${controller.user.value!.info}"),
          15.verticalSpace,
        ],
      ),
    );
  }

  _buildContactView() {
    return Obx(() => EasyButton(
          backgroundColor: COLOR.color_f50d4b,
          height: 44.w,
          width: double.infinity,
          borderRadius: BorderRadius.circular(6.w),
          controller.isUnlock.value == true
              ? (controller.user.value?.contactDtl ?? "")
              : "${controller.user.value?.unlockGold ?? 0}金币解锁",
          textStyle: TextStyle(
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
          onTap: () async {
            if (controller.isUnlock.value) {
              AppUtils.copyToClipboard(controller.user.value?.contactDtl ?? "");
              return;
            }
            final contact = await ContactInputDialog.showDialog();
            if (contact.isEmpty) {
              return;
            }
            if (!controller.confirmReservation(
                controller.user.value!, contact)) {
              _buildGoldNotEnoughGialog();
            }
          },
        ).paddingHorizontal(14.w));
  }

  Widget _buildServiceInfoItemView(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: key,
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        Expanded(
          child: TextView(
            text: value,
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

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
            fromPosition: Jump2VipPageReportFromPositionTypeEnum.zaiXianLuoLiao,
          );
        }).show();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      body: Stack(
        children: [
          Obx(
            () => controller.user.value == null
                ? const SizedBox.shrink()
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTopImageInfoView(),
                        14.verticalSpace,
                        TextView(
                          text: controller.user.value!.nickName ?? "",
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ).paddingLeft(14.w),
                        10.verticalSpace,
                        _buildUserInfoView().paddingLeft(14.w),
                        14.verticalSpace,
                        _buildTipView(),
                        20.verticalSpace,
                        TextView(
                          text: "TA的资料",
                          color: Colors.white,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w500,
                        ).paddingLeft(14.w),
                        10.verticalSpace,
                        _buildServiceInfoView().paddingHorizontal(14.w),
                        14.verticalSpace,
                        _buildContactView(),
                        Get.mediaQuery.padding.bottom.verticalSpace
                      ],
                    ),
                  ),
          ),
          Positioned(
              top: Get.mediaQuery.padding.top,
              left: 14.w,
              child: ImageView(
                src: AppImagePath.meet_detail_back,
                width: 16.w,
                height: 16.w,
              ).onTap(() {
                Get.back();
              })),
        ],
      ),
    );
  }
}
