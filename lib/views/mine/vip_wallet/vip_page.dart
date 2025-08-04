import 'package:tik_tok_app/components/ad_banner/ad_banner.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/pay/enum_pay.dart';
import 'package:tik_tok_app/components/pay/model/vip_model.dart';
import 'package:tik_tok_app/components/pay/pay_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'vip_page_controller.dart';

class VipPage extends GetView<VipPageController> {
  const VipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              15.verticalSpace,

              /// 会员卡图片
              Obx(() => ImageView(
                    src: controller.currentVipCard.value.cardImg ?? "",
                    width: double.infinity,
                    height: 166.w,
                    borderRadius: BorderRadius.circular(10.w),
                    fit: BoxFit.fill,
                  )),
              20.verticalSpace,

              /// 请选择会员卡类型
              ImageView(
                src: AppImagePath.mine_vip_card_type_hint,
                height: 22.w,
              ),
              12.verticalSpace,

              /// 会员卡列表
              _buildCardsView(),
              22.verticalSpace,

              ///广告占位
              AppBgView(
                width: double.infinity,
                height: 60.w,
                radius: 8.w,
                child: AdBanner(
                  height: 60.w,
                  adress: "VIP_CENTER",
                ),
              ),
              20.verticalSpace,

              ///会员卡特权
              ImageView(
                src: AppImagePath.mine_vip_card_desc_hint,
                height: 22.w,
              ),
              12.verticalSpace,

              ///会员卡特权说明
              Obx(() => ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount:
                        controller.currentVipCard.value.rightsDesc?.length ?? 0,
                    itemBuilder: (context, index) {
                      final desc =
                          controller.currentVipCard.value.rightsDesc?[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextView(
                            text: desc?.title ?? '',
                            fontSize: 15.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w500,
                          ),
                          TextView(
                            text: desc?.title ?? "",
                            fontSize: 13.w,
                            color: COLOR.color_999999,
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => 16.verticalSpace,
                  )),
              30.verticalSpace,
            ],
          ).paddingHorizontal(14.w),
        )),

        ///购买按钮
        Obx(() => AppBgView(
              height: 40.w,
              radius: 8.w,
              backgroundColor: COLOR.color_FFB488,
              text: "¥${controller.currentVipCard.value.disPrice ?? 0}购买",
              textSize: 16.w,
              textColor: COLOR.color_BB602A,
              margin: EdgeInsets.symmetric(horizontal: 14.w),
              onTap: () {
                Get.bottomSheet(
                  PayView(
                    amount: controller.currentVipCard.value.disPrice ?? 0,
                    payId: controller.currentVipCard.value.cardId ?? 0,
                    purType: PurTypeEnum.vip,
                    payType: controller.currentVipCard.value.types ?? [],
                    isAddGoldPay: true,
                  ),
                );
              },
            )),
        20.verticalSpace,
      ],
    );
  }

  _buildCardsView() {
    return Obx(() => GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.w,
          childAspectRatio: 1.43,
          children: controller.vipList.map((item) {
            return _buildCardsItemView(item);
          }).toList(),
        ));
  }

  Widget _buildCardsItemView(VipModel item) {
    final selected = controller.currentVipCard.value == item;
    return Stack(
      children: [
        AppBgView(
          height: 76.w,
          onTap: () => controller.currentVipCard.value = item,
          imagePath: selected
              ? AppImagePath.mine_vip_card_item_bg_c
              : AppImagePath.mine_vip_card_item_bg_d,
          fit: BoxFit.fill,
          radius: 10.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              2.verticalSpace,
              TextView(
                text: "¥${price(item)}",
                fontSize: 20.w,
                color: selected ? COLOR.color_BB602A : COLOR.color_F8AC7E,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.89,
              ),
              TextView(
                text: item.cardName ?? "",
                fontSize: 13.w,
                color: selected ? COLOR.color_BB602A : COLOR.color_F8AC7E,
              ),
            ],
          ),
        ),
        if (priceLabel(item) != null)
          Positioned(
              left: 0,
              top: 0,
              child: AppBgView(
                height: 17.w,
                backgroundColor: COLOR.color_ff004e,
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.w),
                    bottomRight: Radius.circular(10.w)),
                child: Text(
                  priceLabel(item)!,
                  style: TextStyle(fontSize: 11.w, color: Colors.white),
                ),
              ))
      ],
    );
  }

  String price(VipModel item) {
    if (item.isNewUserDeduct == true || item.isDeduct == true) {
      return "${item.disPrice ?? item.price ?? 0}";
    }
    return "${item.price ?? 0}";
  }

  String? priceLabel(VipModel item) {
    if (item.isNewUserDeduct == true) {
      return "特价仅限新用户";
    }
    if (item.isDeduct == true) {
      return "限时折扣";
    }
    return null;
  }
}
