import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/signin/dailyfit_model.dart';
import 'package:tik_tok_app/model/signin/signin_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../model/signin/prize_Model.dart';
import '../../../utils/color.dart';
import 'signin_page_controller.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final controller = Get.find<SigninPageController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SigninPageController>(builder: (_) {
      return controller.signin.value.checkinResList == null
          ? const SizedBox.shrink()
          : SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 208.w,
                    child: Stack(
                      children: [
                        ImageView(
                          src: AppImagePath.shi_pin_signin_header_bg,
                          width: 330.w,
                          height: 208.w,
                        ),
                        Positioned(
                          top: 123.w,
                          left: 10.w,
                          child: TextView(
                            text:
                                "总积分${controller.userService.user.userPoints}",
                            fontSize: 12.w,
                            fontWeight: FontWeight.w600,
                            color: COLOR.black,
                          ),
                        ),
                        Positioned(
                          top: 123.w,
                          left: 115.w,
                          child: TextView(
                            text: "累计签到${controller.signin.value.checkinDays}天",
                            fontSize: 12.w,
                            fontWeight: FontWeight.w600,
                            color: COLOR.black,
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: 340.w,
                    height: 326.w,
                    padding: EdgeInsets.only(
                        left: 10.w, right: 10.w, top: 8.w, bottom: 13.w),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImagePath.shi_pin_score_bg),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextView(
                          text: "签到得积分",
                          style: TextStyle(
                            fontSize: 16.w,
                            color: COLOR.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ).marginBottom(10.w),
                        Expanded(
                          child: Wrap(
                            spacing: 8.w,
                            runSpacing: 10.w,
                            children: buildSignin(),
                          ),
                        ),
                        Container(
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ImageView(
                                src: controller.signin.value.checked == false
                                    ? AppImagePath.shi_pin_icon_signin_off
                                    : AppImagePath.shi_pin_icon_signin_on,
                                width: 262.w,
                                height: 38.w,
                              ).onOpaqueTap(() async {
                                if (controller.signin.value.checked == true) {
                                  bool res = await controller.startSignin();
                                  if (res) {
                                    SmartDialog.showToast("签到成功");
                                    controller.getSignin();
                                  }
                                }
                              }),
                              TextView(
                                text: "积分明细 >",
                                style: TextStyle(
                                    fontSize: 14.w,
                                    color: COLOR.hexColor("#fb2d45"),
                                    fontWeight: FontWeight.w600),
                              ).marginOnly(top: 12.w).onOpaqueTap(() {
                                Get.toNamed(Routes.pointsDetailPage);
                              }),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            if (controller.tabIndex.value == 0)
                              Positioned(
                                bottom: -2.w,
                                child: ImageView(
                                  src: AppImagePath.shi_pin_icon_tabbar,
                                  width: 70.w,
                                  height: 10.w,
                                ),
                              ),
                            TextView(
                              text: "福利任务",
                              fontSize: 16.w,
                              fontWeight: controller.tabIndex.value == 0
                                  ? FontWeight.w600
                                  : FontWeight.w600,
                              color: controller.tabIndex.value == 0
                                  ? COLOR.white
                                  : COLOR.white.withValues(alpha: 0.6),
                            ),
                          ],
                        ).onOpaqueTap(() {
                          controller.tabIndex.value = 0;
                        }),
                        SizedBox(
                          width: 30.w,
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            if (controller.tabIndex.value == 1)
                              Positioned(
                                bottom: -2.w,
                                child: ImageView(
                                  src: AppImagePath.shi_pin_icon_tabbar,
                                  width: 70.w,
                                  height: 10.w,
                                ),
                              ),
                            TextView(
                              text: "奖品兑换",
                              fontSize: 16.w,
                              fontWeight: controller.tabIndex.value == 1
                                  ? FontWeight.w600
                                  : FontWeight.w600,
                              color: controller.tabIndex.value == 1
                                  ? COLOR.white
                                  : COLOR.white.withValues(alpha: 0.6),
                            ),
                          ],
                        ).onOpaqueTap(() {
                          controller.tabIndex.value = 1;
                        }),
                      ],
                    ).marginTop(20.w);
                  }),
                  Obx(() {
                    return controller.tabIndex.value == 0
                        ? buildTask()
                        : buildExchange();
                  }),
                ],
              ),
            );
    });
  }

  buildSignin() {
    List<Widget> widgets = [];
    for (var i = 0; i < controller.signin.value.checkinResList!.length; i++) {
      widgets
          .add(buildSigninItem(controller.signin.value.checkinResList![i], i));
    }

    return widgets;
  }

  buildSigninItem(CheckinResList model, int index) {
    if (index == controller.signin.value.checkinResList!.length - 1) {
      return AppBgView(
        width: 156.w,
        height: 86.w,
        alignment: Alignment.center,
        imagePath: index < (controller.signin.value.checkinDays ?? 0)
            ? AppImagePath.shi_pin_big_on
            : AppImagePath.shi_pin_big_off,
        // radius: 5.w,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 156.w,
              height: 86.w,
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 74.w,
                    height: 63.w,
                    padding: EdgeInsets.only(
                      top: 4.w,
                    ),
                    child: Column(
                      children: [
                        TextView(
                          text: model.desc.toString(),
                          style: TextStyle(
                            fontSize: 13.w,
                            color: COLOR.white,
                          ),
                        ).marginBottom(6.w),
                        ImageView(
                          src: AppImagePath.shi_pin_glod,
                          width: 32.w,
                          height: 32.w,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 156.w,
                    height: 23.w,
                    alignment: Alignment.center,
                    child: TextView(
                        text: getSigninDesc(
                          model,
                        ),
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                        color: model.checkinType == 1
                            ? COLOR.color_333333
                            : COLOR.white),
                  )
                ],
              ),
            ),
            if (index < (controller.signin.value.checkinDays ?? 0)) ...[
              Positioned(
                top: 0.w,
                left: 0.w,
                right: 0.w,
                child: Container(
                  width: 156.w,
                  height: 63.w,
                  decoration: BoxDecoration(
                    color: COLOR.hexColor("#000000").withValues(alpha: 0.6),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.w),
                      topRight: Radius.circular(8.w),
                    ),
                  ),
                ),
              ),
              Positioned(
                child: Center(
                  child: ImageView(
                    src: AppImagePath.shi_pin_bonus,
                    width: 51.w,
                    height: 38.w,
                  ).marginOnly(bottom: 20.w),
                ),
              ),
            ]
          ],
        ),
      );
    }
    return AppBgView(
      width: 74.w,
      height: 86.w,
      alignment: Alignment.center,
      imagePath: index < (controller.signin.value.checkinDays ?? 0)
          ? AppImagePath.shi_pin_icon_signin_checked
          // radius: 5.w,  AppImagePath.shi_pin_icon_signin_un_checked
          : AppImagePath.shi_pin_icon_signin_un_checked,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 74.w,
            height: 86.w,
            alignment: Alignment.center,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 74.w,
                  height: 63.w,
                  padding: EdgeInsets.only(
                    top: 4.w,
                  ),
                  child: Column(
                    children: [
                      TextView(
                        text: model.desc.toString(),
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.white,
                        ),
                      ).marginBottom(6.w),
                      ImageView(
                        src: AppImagePath.shi_pin_glod,
                        width: 32.w,
                        height: 32.w,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 74.w,
                  height: 23.w,
                  alignment: Alignment.center,
                  child: TextView(
                      text: getSigninDesc(model),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                      color: model.checked == true
                          ? COLOR.color_333333
                          : COLOR.white),
                )
              ],
            ),
          ),
          if (index < (controller.signin.value.checkinDays ?? 0)) ...[
            Positioned(
              top: 0.w,
              left: 0.w,
              right: 0.w,
              child: Container(
                width: 74.w,
                height: 63.w,
                decoration: BoxDecoration(
                  color: COLOR.hexColor("#000000").withValues(alpha: 0.6),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8.w),
                    topRight: Radius.circular(8.w),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 12.w,
              right: 12.w,
              top: 12.w,
              child: ImageView(
                src: AppImagePath.shi_pin_bonus,
                width: 51.w,
                height: 38.w,
              ),
            ),
          ]
        ],
      ),
    );
  }

  buildPrizeItem(PrizeModel model) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      margin: EdgeInsets.only(bottom: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ImageView(
                src: getExchangeTypeImagePath(model.redemptionType ?? 0),
                width: 44.w,
                height: 44.w,
              ).marginOnly(right: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text:
                        '${model.redemptionName.toString()}*${model.redemptionNum}',
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                    color: COLOR.black,
                  ),
                  TextView(
                    text: "消耗 ${model.redemptionIntegral} 积分",
                    fontSize: 13.w,
                    fontWeight: FontWeight.w400,
                    color: COLOR.color_666666,
                  ),
                ],
              )
            ],
          ),
          ImageView(
            src: model.status == 1
                ? AppImagePath.shi_pin_exchange_on
                : AppImagePath.shi_pin_exchange_off,
            width: 60.w,
            height: 30.w,
          ).onOpaqueTap(() {
            controller.exchangePrize(model);
          })
        ],
      ),
    );
  }

  getExchangeTypeImagePath(int redemptionType) {
    switch (redemptionType) {
      case 3: //会员
        return AppImagePath.shi_pin_exchange_vip_bg;
      case 2: //ai 换脸
        return AppImagePath.shi_pin_exchange_ai_change_bg;
      case 1: //金币
        return AppImagePath.shi_pin_exchange_gold_bg;
      case 5: //ai 去衣
        return AppImagePath.shi_pin_exchange_ai_out_bg;
      default:
        return AppImagePath.shi_pin_exchange_vip_bg;
    }
  }

  getDailyFitTypeImagePath(int dailyBenefitNum) {
    switch (dailyBenefitNum) {
      case 1: //金币
        return AppImagePath.shi_pin_task_login;
      case 2: //金币
        return AppImagePath.shi_pin_task_comment;
      case 3: //金币
        return AppImagePath.shi_pin_task_release;
      case 4: //金币
        return AppImagePath.shi_pin_task_watch;
      case 5: //金币
        return AppImagePath.shi_pin_task_online;
      case 6: //金币
        return AppImagePath.shi_pin_task_share;
    }
  }

  getSigninDesc(CheckinResList m) {
    String desc = "";
    for (var i = 0; i < m.checkInGifts!.length; i++) {
      desc += getSigninItemDesc(
          m.checkInGifts![i].giftId ?? '', m.checkInGifts![i].giftNum ?? 0);
      if (i < m.checkInGifts!.length - 1) {
        desc += " ";
      }
    }
    return desc;
  }

  getSigninItemDesc(String giftId, int count) {
    switch (giftId) {
      case 'userPoints': //未签到
        return "${count > 0 ? "$count" : "0"}积分";
      case 'aiNum': //ai 去衣
        return "ai去衣${count > 0 ? "*$count" : ""}";
      case 'gold': //观影券
        return "金币${count > 0 ? "*$count" : ""}";
      case 'canDownloadNum': //金币会员
        return "视频下载${count > 0 ? "*$count" : ""}";
      default: //未签到
        return "10积分";
    }
  }

  dealWithGiftList(List<CheckinGiftList> giftList) {
    String giftMsg = '';
    for (var i = 0; i < giftList.length; i++) {
      giftMsg = giftMsg +
          dealWithGiftMsg(giftList[i].giftId ?? '', giftList[i].giftNum ?? 0);
    }
    return giftMsg;
  }

  dealWithGiftMsg(String giftId, int count) {
    switch (giftId) {
      case 'userPoints':
        return "${count > 0 ? "$count" : "0"}积分 ";
      case 'aiNum': //ai 去衣
        return "ai去衣${count > 0 ? "*$count" : ""}次 ";
      case 'gold': //观影券
        return "金币${count > 0 ? "*$count" : ""} ";
      case 'canDownloadNum': //金币会员
        return "视频下载${count > 0 ? "*$count" : ""}次 ";
      default: //未签到
        return "10积分 ";
    }
  }

  buildExchange() {
    return Container(
      margin: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
      padding: EdgeInsets.only(top: 18.w, bottom: 8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.w),
        color: const Color(0xFFd8cfff),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return buildPrizeItem(controller.prizeList[index]);
        },
        itemCount: controller.prizeList.length,
      ),
    );
  }

  buildTask() {
    return Container(
      margin: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
      padding: EdgeInsets.only(top: 18.w, bottom: 8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.w),
        color: const Color(0xFFd8cfff),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return buildTaskItem(controller.dailyFitList[index]);
        },
        itemCount: controller.dailyFitList.length,
      ),
    );
  }

  buildTaskItem(DailyFitModel model) {
    String conten = dealWithGiftList(model.checkinGiftList ?? []);
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      margin: EdgeInsets.only(bottom: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ImageView(
                src: getDailyFitTypeImagePath(model.dailyBenefitNum ?? 0),
                width: 44.w,
                height: 44.w,
              ).marginOnly(right: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: model.dailyBenefitName.toString(),
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                    color: COLOR.black,
                  ),
                  TextView(
                    text: "奖励 $conten",
                    fontSize: 13.w,
                    fontWeight: FontWeight.w400,
                    color: COLOR.color_666666,
                  ),
                ],
              )
            ],
          ),
          ImageView(
            src: model.status == 2
                ? AppImagePath.shi_pin_task_off
                : model.whetherStatus == 1
                    ? AppImagePath.shi_pin_task_off
                    : AppImagePath.shi_pin_task_on,
            width: 60.w,
            height: 30.w,
          ).onOpaqueTap(() {
            controller.getDailyFit(model);
          })
        ],
      ),
    );
  }
}
