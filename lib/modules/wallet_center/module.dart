import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/components/pay/model/gold_model.dart';

import 'controller.dart';

class GoldCoinModule extends GetView<GoldCoinController> {
  const GoldCoinModule({super.key});

  static getPayTypeIcon(String payMent) {
    String icon = '';
    switch (payMent) {
      case '1001': //支付宝
        icon = AppImagePath.pay_zfb;
        break;
      case '1002': //微信
        icon = AppImagePath.pay_wx;
        break;
      default: //余额
        icon = AppImagePath.pay_balance;
        break;
    }
    return icon;
  }

  static getPayTypeName(String payMent) {
    String name = '';
    switch (payMent) {
      case '1001': //支付宝
        name = '支付宝';
        break;
      case '1002': //微信
        name = '微信';
        break;
      default: //余额
        name = '余额';
        break;
    }
    return name;
  }

  Widget _buildSubTitle(String title, {String? subTitle}) {
    return Text.rich(
      textAlign: TextAlign.left,
      TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              fontSize: 16.w,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (subTitle != null)
            TextSpan(
              text: subTitle,
              style: TextStyle(
                fontSize: 14.w,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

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
          // TextView(text: '金币余额', color: COLOR.color_999999, fontSize: 15.w),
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

  Widget _buildGoldCardView(GoldModel card) {
    return Stack(
      children: [
        Container(),
        Positioned(
            top: 9.w,
            left: 0,
            right: 0,
            bottom: 0,
            child: Obx(() => GestureDetector(
                  onTap: () {
                    controller.setGoldCard(card);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          controller.currentGoldCard.value.goldId == card.goldId
                              ? const Color(0xfff50d4b)
                              : const Color(0xffffffff).withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(12.w),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // const SizedBox.shrink(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppImagePath.icons_gold,
                              width: 18.w,
                            ),
                            Text(
                              "${card.goldNum}金币",
                              style: TextStyle(
                                fontSize: 17.w,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            )
                          ],
                        ),
                        Container(
                            alignment: Alignment.center,
                            child: Text(
                              "售价${card.disPrice}元",
                              style: TextStyle(
                                  fontSize: 13.w,
                                  color: Colors.white.withValues(alpha: 0.8)),
                            ))
                      ],
                    ),
                  ),
                ))),
        if (card.freeGoldNum != null && card.freeGoldNum! > 0)
          Positioned(
              top: 0,
              right: 0,
              width: 72.w,
              height: 18.w,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(12.w),
                    bottomLeft: Radius.circular(12.w),
                  ),
                  color: const Color(0xffffce6a),
                ),
                child: Text(
                  "送${card.freeGoldNum}金币",
                  style: TextStyle(
                    fontSize: 10.w,
                    color: const Color(0xff8f4500),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )),
      ],
    );
  }

  Widget _buildPayTypeItem(RechargeTypeModel type) {
    return Row(
      spacing: 12.w,
      children: [
        Image.asset(
          getPayTypeIcon(type.payMent),
          width: 44.w,
          height: 44.w,
        ),
        Text(
          getPayTypeName(type.payMent),
          style: TextStyle(
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Container(),
        ),
        GestureDetector(
            onTap: () {
              controller.setPayType(type);
            },
            child: Image.asset(
              controller.currentRechargeType.value.payMent == type.payMent
                  ? AppImagePath.pay_checked
                  : AppImagePath.pay_check,
              width: 26.w,
              height: 26.w,
            ))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 14.w,
            right: 14.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              15.verticalSpace,

              /// 余额信息
              _buildBalanceInfoView(),
              20.verticalSpace,
              _buildSubTitle('选择金额', subTitle: '(金币比例1:1)'),
              10.verticalSpace,
              Obx(() => GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    mainAxisSpacing: 10.w,
                    crossAxisSpacing: 10.w,
                    childAspectRatio: 104 / 100,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      ...controller.goldList.map(_buildGoldCardView),
                    ],
                  )),
              10.verticalSpace,
              _buildSubTitle('购买权益'),
              10.verticalSpace,
              Container(
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  AppImagePath.vip_gold_qy,
                  width: 216.w,
                ),
              ),
              _buildSubTitle('选择支付方式'),
              10.verticalSpace,
              Obx(() => Column(
                    spacing: 17.w,
                    children: [
                      ...(controller.currentGoldCard.value.types ?? [])
                          .map((e) => _buildPayTypeItem(e)),
                      // _buildPayTypeItem(RechargeTypeModel.balance()),
                    ],
                  ))
            ],
          ),
        )),
        Obx(() {
          if (controller.currentRechargeType.value.payMent.isEmpty) {
            return const SizedBox.shrink();
          }

          return GestureDetector(
            onTap: () {
              controller.pay();
            },
            child: Container(
              padding: EdgeInsets.only(
                left: 15.w,
                right: 15.w,
                bottom: 10.h,
                top: 10.h,
              ),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.w),
                  color: const Color(0xfff50d4b),
                ),
                child: Obx(() => controller.currentGoldCard.value.goldId != null
                    ? Text(
                        "¥${controller.currentGoldCard.value.price}购买",
                        style: TextStyle(
                          fontSize: 16.w,
                          color: Colors.white,
                        ),
                      )
                    : const SizedBox.shrink()),
              ),
            ),
          );
        })
      ],
    );
  }
}
