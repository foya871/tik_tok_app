// import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/rich_text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/pay/pay_utils.dart';

// import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/app_utils.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'model/recharge_type_model.dart';

/// 通用支付页面
/// 具体UI样式排版可以自行改动
class PayView extends StatefulWidget {
  final int amount; //支付金额
  final int payId; //购买的ID
  final int payNumber; //购买的数量
  //购买类型 (1-常规充值; 2-购买VIP; 3-购买金币; 4-购买门票; 5-购买AI_VIP会员)
  final int purType;
  final List<RechargeTypeModel> payType; //支付类型
  final int source; //来源 0:平台

  final bool isShowBalance; //是否显示余额
  final bool isAddBalancePay; //是否添加余额支付
  final bool isAddGoldPay; //是否添加余额支付
  final bool isDefaultSelectedFirst; //是否默认选中第一个
  final bool isShowNotPayType; //是否显示没有支付方式
  final bool isShowPayFeedback; //是否显示支付问题反馈
  final GestureTapCallback? onTapPayFeedback; //支付问题反馈点击事件
  final Function(RechargeTypeModel purType)? onPaySelected; //选择的支付类型回调
  final Function()? onPaySuccess; //成功后才回调

  const PayView({
    super.key,
    required this.amount,
    required this.payId,
    this.payNumber = 1,
    required this.purType,
    required this.payType,
    this.source = 0,
    this.isShowBalance = true,
    this.isAddBalancePay = true,
    this.isAddGoldPay = false,
    this.isDefaultSelectedFirst = true,
    this.isShowNotPayType = true,
    this.isShowPayFeedback = true,
    this.onTapPayFeedback,
    this.onPaySelected,
    this.onPaySuccess,
  });

  @override
  State<PayView> createState() => PayViewState();
}

class PayViewState extends State<PayView> {
  late int amount; //支付金额
  late int payId; //购买的ID
  late int payNumber; //购买的数量
  late int purType; //购买类型
  late double balance; //余额
  late int source; //来源
  late List<RechargeTypeModel> payType; //支付类型
  final currentPayType = RechargeTypeModel.empty().obs;

  final userService = Get.find<UserService>();

  @override
  void initState() {
    super.initState();
    amount = widget.amount;
    payId = widget.payId;
    payNumber = widget.payNumber;
    purType = widget.purType;
    payType = widget.payType;
    balance = userService.assets.bala ?? 0;
    source = widget.source;

    if (widget.isAddBalancePay) {
      if (!payType.any((element) => element.payMent == '0001')) {
        payType.add(RechargeTypeModel.balance());
      }
    }
    if (widget.isAddGoldPay) {
      if (!payType.any((element) => element.payMent == '1004')) {
        payType.add(RechargeTypeModel.gold());
      }
    }

    if (widget.isDefaultSelectedFirst) {
      currentPayType.value = payType.first;
      widget.onPaySelected?.call(currentPayType.value);
    }
  }

  @override
  void didUpdateWidget(PayView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.payType != oldWidget.payType) {
      payType = widget.payType;
      if (widget.isAddBalancePay) {
        if (!payType.any((element) => element.payMent == '0001')) {
          payType.add(RechargeTypeModel.balance());
        }
      }

      if (widget.isAddGoldPay) {
        if (!payType.any((element) => element.payMent == '1004')) {
          payType.add(RechargeTypeModel.gold());
        }
      }

      if (widget.isDefaultSelectedFirst) {
        currentPayType.value = payType.first;
        widget.onPaySelected?.call(currentPayType.value);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    /// 使用Wrap包裹，可以让子widget自适应高度
    return Wrap(
      children: [
        _buildContentView(),
      ],
    );
  }

  /// 弹窗的内容
  _buildContentView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: Styles.borderRaidus.toast,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 关闭按钮
          5.verticalSpace,
          _buildCloseButton(),
          // 支付金额
          _buildAmountView(),
          20.verticalSpace,
          // 选择支付方式
          _buildTitleView(),

          // 支付选项
          15.verticalSpace,
          _buildPayTypesView(),
          // //支付提示
          // 20.verticalSpace,
          // _buildTipsView(),
          // 支付按钮
          20.verticalSpace,
          _buildPayButtonView(),
          // // 支付问题反馈
          // 15.verticalSpace,
          // _buildPayFeedbackView(),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildCloseButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
          onTap: () {},
          child: ImageView(
            src: AppImagePath.app_default_pay_close,
            width: 24.w,
            height: 24.w,
          )),
    );
  }

  /// 标题
  _buildTitleView() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        '选择支付方式',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// 支付金额
  _buildAmountView() {
    return Align(
      alignment: Alignment.center,
      child: RichTextView(
        text: '¥ ${widget.amount}',
        style: TextStyle(
          color: COLOR.black,
          fontSize: 26.w,
          fontWeight: FontWeight.w500,
        ),
        specifyTexts: ['${widget.amount}'],
        highlightStyle: TextStyle(
          color: COLOR.black,
          fontSize: 34.w,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// 支付选项
  _buildPayTypesView() {
    return payType.isEmpty
        ? widget.isShowNotPayType
            ? _buildNotPayTypeView()
            : const SizedBox.shrink()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: payType.length,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  currentPayType.value = payType[index];
                  widget.onPaySelected?.call(currentPayType.value);
                },
                child: Obx(() => _buildPayOptionsItemView(
                    payType[index], currentPayType.value == payType[index])),
              );
            },
          );
  }

  /// 没有支付方式
  _buildNotPayTypeView() {
    return Container(
      width: double.infinity,
      height: 50.w,
      alignment: Alignment.center,
      child: Text(
        "暂无支付方式",
        style: TextStyle(color: Colors.grey, fontSize: 14.sp),
      ),
    );
  }

  /// 支付选项Item
  _buildPayOptionsItemView(RechargeTypeModel rechargeType, bool isSelected) {
    String icon = AppUtils.getPayTypeToImagePath(rechargeType: rechargeType);

    return SizedBox(
      height: 52.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(icon, width: 32.w, height: 32.w),
              10.horizontalSpace,
              Text(
                rechargeType.name,
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
              ),
              rechargeType.payMent == "0001" && widget.isShowBalance
                  ? Text(
                      '(${balance.toStringAsFixed(2)})',
                      style: TextStyle(
                        color: COLOR.color_666666,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
          Icon(
            isSelected
                ? Icons.check_circle_rounded
                : Icons.check_circle_outline,
            color: isSelected ? COLOR.color_ff004e : COLOR.color_999999,
            size: 22.w,
          ),
        ],
      ),
    );
  }

  /// 支付提示
  _buildTipsView() {
    final style = TextStyle(
      color: COLOR.color_8D8587,
      fontSize: 10.w,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('支付小贴士',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 12.w,
            )),
        Text('1.跳转后请及时付款，超时支付无法到账，需要重新发起', style: style),
        Text('2、支付成功后，会有一定的时间延时，请耐心等待。当等待时间过长时，欢迎骚扰容服小姐姐，', style: style),
        Text('3.每天发起支付不可超过5次，连续发起且未支付，当心账号将回加入黑名单', style: style),
        Text('4.支付通道在夜间比较忙碌，为保证您的体验，尽量选择白天支付', style: style),
        Text('5.当前支付方式无法完成支付时，请切换不同支付方式尝试', style: style),
      ].joinHeight(8.w),
    );
  }

  /// 支付按钮
  _buildPayButtonView() {
    return GestureDetector(
      onTap: () {
        PayUtils.checkPay(
          amount: widget.amount,
          payNumber: widget.payNumber,
          purType: widget.purType,
          source: widget.source,
          payId: widget.payId,
          balance: balance,
          gold: userService.assets.gold ?? 0,
          currentPayType: currentPayType.value,
          onSuccess: () {
            userService.updateAll();
            widget.onPaySuccess?.call();
          },
        );
      },
      child: Container(
        width: double.infinity,
        height: 40.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: COLOR.color_ff3c4d,
          borderRadius: BorderRadius.circular(6.w),
        ),
        child: Text(
          "确认付款",
          style: TextStyle(color: COLOR.white, fontSize: 14.sp),
        ),
      ),
    );
  }

  /// 支付问题反馈
  _buildPayFeedbackView() {
    return Container(
      child: !widget.isShowPayFeedback
          ? const SizedBox.shrink()
          : Center(
              child: RichText(
                  text: TextSpan(
                children: [
                  TextSpan(
                      text: '支付问题反馈，点击',
                      style: TextStyle(
                          color: COLOR.color_666666, fontSize: 12.sp)),
                  TextSpan(
                    text: '联系在线客服',
                    style: TextStyle(color: COLOR.white, fontSize: 12.sp),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        if (widget.onTapPayFeedback == null) {
                          kOnLineService();
                        } else {
                          widget.onTapPayFeedback?.call();
                        }
                      },
                  ),
                ],
              )),
            ),
    );
  }
}
