import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/pay/enum_pay.dart';
import 'package:tik_tok_app/components/pay/model/gold_model.dart';
import 'package:tik_tok_app/components/pay/pay_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/color.dart';
import 'wallet_page_controller.dart';

class WalletPage extends GetView<WalletPageController> {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              15.verticalSpace,

              /// 余额信息
              _buildBalanceInfoView(),
              20.verticalSpace,

              /// 请选择会员卡类型
              ImageView(
                src: AppImagePath.mine_vip_gold_recharge_hint,
                height: 22.w,
              ),
              12.verticalSpace,

              /// 会员卡列表
              _buildGoldsView(),
              22.verticalSpace,
            ],
          ).paddingHorizontal(14.w),
        )),

        ///购买按钮
        AppBgView(
          height: 40.w,
          radius: 6.w,
          backgroundColor: COLOR.color_ff004e,
          text: "立即充值",
          textSize: 16.w,
          textColor: COLOR.white,
          margin: EdgeInsets.symmetric(horizontal: 14.w),
          onTap: () {
            Get.bottomSheet(
              PayView(
                amount: (controller.currentGoldCard.value.price ?? 0.0).toInt(),
                payId: controller.currentGoldCard.value.goldId ?? 0,
                purType: PurTypeEnum.gold,
                payType: controller.currentGoldCard.value.types ?? [],
              ),
            );
          },
        ),
        20.verticalSpace,
      ],
    );
  }

  _buildBalanceInfoView() {
    return AppBgView(
      backgroundColor: COLOR.color_222222,
      radius: 12.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          TextView(text: '金币余额', color: COLOR.color_999999, fontSize: 15.w),
          10.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            textBaseline: TextBaseline.alphabetic,
            children: [
              ImageView(
                src: AppImagePath.mine_vip_icon_gold,
                width: 18.w,
                height: 18.w,
              ),
              5.horizontalSpace,
              Obx(() => TextView(
                    text: '${controller.userService.assets.gold ?? 0}',
                    color: COLOR.color_FAA100,
                    fontSize: 36.w,
                    fontWeight: FontWeight.bold,
                    textHeight: 0.8,
                  )),
              const Spacer(),
              AppBgView(
                width: 76.w,
                height: 34.w,
                radius: 6.w,
                backgroundColor: COLOR.color_ff004e,
                text: '提现',
                textSize: 16.w,
                textColor: COLOR.white,
                onTap: () {
                  Get.toNamed(Routes.withdraw);
                },
              ),
            ],
          ),
          22.verticalSpace,
          Row(
            children: [
              TextView(
                text: '人民币余额：',
                color: COLOR.color_999999,
                fontSize: 14.w,
              ),
              Obx(() => TextView(
                    text: '${controller.userService.assets.bala ?? 0}',
                    color: COLOR.color_FAA100,
                    fontSize: 14.w,
                  )),
              const Spacer(),
              TextView(
                text: '我的收益 >',
                color: COLOR.color_999999,
                fontSize: 14.w,
              ).onOpaqueTap(() => Get.toNamed(Routes.myEarnings)),
            ],
          ),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildGoldsView() {
    return Obx(() => GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.w,
          childAspectRatio: 1.43,
          children: controller.goldList.map((item) {
            return _buildCardsItemView(item);
          }).toList(),
        ));
  }

  Widget _buildCardsItemView(GoldModel item) {
    return Obx(() => Stack(
          children: [
            AppBgView(
              height: 76.w,
              onTap: () => controller.currentGoldCard.value = item,
              backgroundColor: controller.currentGoldCard.value == item
                  ? COLOR.color_FFBE97.withValues(alpha: 0.1)
                  : COLOR.color_222222,
              border: Border.all(
                  color: controller.currentGoldCard.value == item
                      ? COLOR.color_FFBE97.withValues(alpha: 0.2)
                      : Colors.transparent,
                  width: 1),
              radius: 10.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextView(
                    text: "${item.goldNum}金币",
                    fontSize: 17.w,
                    color: controller.currentGoldCard.value == item
                        ? COLOR.color_FAA100
                        : COLOR.color_999999,
                  ),
                  5.verticalSpace,
                  TextView(
                    text: "售价${item.price}元",
                    fontSize: 13.w,
                    color: controller.currentGoldCard.value == item
                        ? COLOR.color_FAA100
                        : COLOR.color_999999,
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
