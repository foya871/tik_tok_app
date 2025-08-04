import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/popup/dialog/abstract_dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/chat/group_chat_message_model.dart';
import 'package:tik_tok_app/utils/color.dart';

class ReceiveRedEnvelopesDialog extends AbstractDialog {
  ReceiveRedEnvelopesDialog({
    required this.message,
    required this.receiveAction,
  }) : super(borderRadius: Styles.borderRadius.l);

  final GroupChatMessageModel message;
  final VoidCallback receiveAction;

  @override
  Widget build() {
    return AppBgView(
      width: 280.w,
      height: 354.w,
      borderRadius: BorderRadius.circular(12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 134.w,
            child: Stack(
              children: [
                const ImageView(
                  src: AppImagePath.chat_receive_red_envelope_back,
                  width: double.infinity,
                  height: double.infinity,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    24.w.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ImageView(
                          src: message.sendLogo ?? "",
                          width: 40.w,
                          height: 40.w,
                          borderRadius: BorderRadius.circular(40.w / 2),
                        ),
                        6.horizontalSpace,
                        TextView(
                          text: message.sendNickName ?? "",
                          color: Colors.white,
                          fontSize: 15.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    9.verticalSpace,
                    TextView(
                      text: message.redEnvelopeType == 1 ? "金币红包" : "会员红包",
                      color: Colors.white,
                      fontSize: 20.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                )
              ],
            ),
          ),
          20.verticalSpace,
          TextView(
            text: "恭喜领取到",
            color: COLOR.color_666666,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
          20.verticalSpace,
          TextView(
            text:
                "${message.awardNum}${message.redEnvelopeType == 1 ? "金币" : "天"}",
            color: COLOR.color_FA9D3B,
            fontSize: 24.w,
            fontWeight: FontWeight.w600,
          ),
          9.verticalSpace,
          TextView(
            text: "已存入钱包，可用于发红包",
            color: COLOR.color_666666,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
          31.verticalSpace,
          EasyButton(
            "开心收下",
            backgroundColor: COLOR.color_f50d4b,
            width: 149.w,
            height: 40.w,
            borderRadius: BorderRadius.circular(42.w / 2),
            textStyle: TextStyle(
                color: Colors.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500),
            onTap: () {
              Get.back();
              receiveAction();
            },
          ),
        ],
      ),
    );
  }
}
