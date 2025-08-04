import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';
import 'package:tik_tok_app/components/pay/model/vip_model.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/logger.dart';

import 'controller.dart';

Color _defaultBorderColor = const Color(0xffffffff).withValues(alpha: .4);
Color _selectedBorderColor = const Color(0xfff50d4b);
Color _defaultTextColor = const Color(0xffffffff).withValues(alpha: .6);

class VipModule extends GetView<VipModuleController> {
  const VipModule({super.key});

  getRightsImg(int cardType) {
    switch (cardType) {
      case 6:
        return AppImagePath.vip_desc_6;
      case 7:
        return AppImagePath.vip_desc_7;
      case 9:
        return AppImagePath.vip_desc_9;
      default:
        return '';
    }
  }

  static List<String> rightsAndInterestImgs = [
    '',
    AppImagePath.vip_g_r,
    AppImagePath.vip_w_r,
    AppImagePath.vip_m_r,
    AppImagePath.vip_y_r,
    AppImagePath.vip_f_r,
    AppImagePath.vip_d_r,
    AppImagePath.vip_d_r2,
    AppImagePath.vip_d_r,
    AppImagePath.vip_zhi_bo_r,
  ];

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

  Widget _buildCardBase(VipModel card) {
    final isSelected = controller.currentVipCard.value.cardId == card.cardId;
    final borderColor = isSelected ? _selectedBorderColor : _defaultBorderColor;
    final borderWidth = isSelected ? 2.w : 1.w;
    final textColor = isSelected ? _selectedBorderColor : _defaultTextColor;
    return Padding(
      padding: EdgeInsets.only(top: 7.0.h),
      child: GestureDetector(
        onTap: () {
          controller.setVipCard(card);
        },
        child: Container(
          width: 116.w,
          height: 140.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.w),
              border: Border.all(
                color: borderColor,
                width: borderWidth,
              )),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const SizedBox(
                height: 1,
              ),
              Text(
                "${card.cardName}",
                style: TextStyle(
                  fontSize: 14.w,
                  color: textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "¥${card.disPrice}",
                style: TextStyle(
                  fontSize: 26.w,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              Text(
                "原价¥${card.price}",
                style: TextStyle(
                  fontSize: 14.w,
                  color: textColor,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: textColor,
                  decorationThickness: 2.w,
                  decorationStyle: TextDecorationStyle.solid,
                ),
              ),
              SizedBox(
                height: 4.h,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardItem(VipModel card) {
    return Stack(
      children: [
        _buildCardBase(card),
        if (card.expiredTime != null && card.expiredTime! > 0)
          Positioned(
              top: 0,
              right: 0,
              child: _CountDown(expiredTime: card.expiredTime!)),
      ],
    );
  }

  Widget _buildSubTitle(String title) {
    return Container(
        padding: EdgeInsets.only(
          top: 15.h,
          left: 15.w,
          right: 15.w,
          bottom: 10.h,
        ),
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16.w,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ));
  }

  Widget _buildSelectedCardRightsAndInterests(int? cardType) {
    logger.d("Selected card type: $cardType");
    // debugPrint("cardType: $cardType");
    return cardType != null
        ? Container(
            padding: EdgeInsets.only(
              left: 15.w,
              right: 15.w,
            ),
            child: Image.asset(
              getRightsImg(cardType),
              width: double.infinity,
            ),
          )
        : const SizedBox.shrink();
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSubTitle("选择开通会员"),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(
                  left: 15.w,
                  right: 15.w,
                ),
                child: Obx(() => Row(
                      spacing: 8.w,
                      children: [
                        ...controller.vipList.map(_buildCardItem),
                      ],
                    )),
              ),
              _buildSubTitle("会员权益"),
              Obx(() => _buildSelectedCardRightsAndInterests(
                    controller.currentVipCard.value.cardType,
                  )),
              _buildSubTitle("选择支付方式"),
              Padding(
                padding: EdgeInsets.only(left: 15.w, right: 15.w),
                child: Obx(() => Column(
                      spacing: 17.w,
                      children: [
                        ...(controller.currentVipCard.value.types ?? [])
                            .map((e) => _buildPayTypeItem(e)),
                        // _buildPayTypeItem(RechargeTypeModel.balance()),
                      ],
                    )),
              )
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
                child: Obx(() => controller.currentVipCard.value.cardId != null
                    ? Text(
                        "¥${controller.currentVipCard.value.disPrice}购买",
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

class _CountDown extends StatefulWidget {
  const _CountDown({super.key, required this.expiredTime});

  final int expiredTime;

  @override
  State<_CountDown> createState() => _CountDownState();
}

class _CountDownState extends State<_CountDown> {
  late Timer _timer;
  int _totalSeconds = 0;

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.expiredTime ~/ 1000;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _totalSeconds--;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _formatTime() {
    final hours = _totalSeconds ~/ 3600;
    final minutes = (_totalSeconds % 3600) ~/ 60;
    final seconds = _totalSeconds % 60;
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 100.w,
        height: 18.h,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(
          right: 10.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(12.w),
            bottomLeft: Radius.circular(12.w),
          ),
          color: Colors.white,
        ),
        child: Text(
          "倒计时: ${_formatTime()}",
          style: TextStyle(
            fontSize: 10.w,
            color: _selectedBorderColor,
          ),
        ));
  }
}
