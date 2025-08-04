import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../model/up/collection_model.dart';
import '../../services/user_service.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../pay/model/recharge_type_model.dart';
import '../pay/pay_utils.dart';
import 'confirm_buy_bottom_sheet.dart';

class CollectPayTypeBottomSheet extends StatelessWidget {
  final CollectionModel model;
  final VoidCallback onPaySuccess;

  const CollectPayTypeBottomSheet(this.model, this.onPaySuccess, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_262626,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
      ),
      width: 1.sw,
      child: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 45.r,
              ),
              Text(
                "购买合集",
                style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColor.white,
                    fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child: Padding(
                  padding: EdgeInsets.all(10.r),
                  child: Image.asset(
                    'AppImagePath.community_close',
                    width: 25.r,
                  ),
                ),
              ),
            ],
          ),
          ...model.choicePrices
                  ?.map((item) => buildVipTypeCell(
                      item.icon ?? '', item.choiceTitle ?? '', item.price ?? 0))
                  .toList() ??
              [],
          // buildVipTypeCell(
          //   AppImagePath.mine_ic_vip_season,
          //   "合集季卡",
          //   50,
          // ),
          // Divider(
          //   height: 1.r,
          //   color: AppColor.white.withValues(alpha: 0.1),
          //   indent: 10.w,
          //   endIndent: 10.w,
          // ),
          // buildVipTypeCell(AppImagePath.mine_ic_vip_month, "合集月卡", 30),
          // Divider(
          //   height: 1.r,
          //   color: AppColor.white.withValues(alpha: 0.1),
          //   indent: 10.w,
          //   endIndent: 10.w,
          // ),
          // buildVipTypeCell(AppImagePath.mine_ic_vip_week, "合集周卡", 10),
        ],
      ),
    );
  }

  Widget buildVipTypeCell(String icon, String title, int price) {
    return GestureDetector(
      onTap: () {
        var userService = Get.find<UserService>();
        ConfirmBuyBottomSheet(
            priceText: "$price金币",
            onTapConfirm: () {
              PayUtils.checkPay(
                amount: price,
                payNumber: 1,
                purType: PurTypeEnum.gold,
                source: 0,
                payId: model.choiceId ?? 0,
                balance: userService.assets.bala ?? 0,
                gold: userService.assets.gold ?? 0,
                currentPayType: RechargeTypeModel.gold(),
                onSuccess: () {
                  userService.updateAll();
                  onPaySuccess.call();
                  // widget.onPaySuccess?.call();
                },
              );
            }).show();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
          width: 1.h,
          color: AppColor.white.withValues(alpha: 0.1),
        ))),
        child: Row(
          children: [
            ImageView(
              src: icon,
              width: 52.w,
              height: 64.h,
              fit: BoxFit.contain,
              borderRadius: BorderRadius.circular(8.r),
            ),
            SizedBox(
              width: 10.w,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 16.sp, color: AppColor.white),
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: AppColor.color_fb003e,
                borderRadius: BorderRadius.circular(5.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
              child: Row(
                children: [
                  Image.asset(
                    AppImagePath.mine_ic_collect_coin,
                    width: 18.r,
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(
                    "$price金币",
                    style: TextStyle(fontSize: 15.sp, color: AppColor.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showCollectPayTypeBottomSheet(
    CollectionModel model, VoidCallback onPaySuccess) {
  Get.bottomSheet(
    CollectPayTypeBottomSheet(model, onPaySuccess),
  );
}
