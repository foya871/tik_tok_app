import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

class SendRedEnvelopesDialog extends AbstractBottomSheet {
  final numInputController = TextEditingController();
  final goldNumInputController = TextEditingController();
  final void Function(String num, String goldNum)? ensurePay;

  SendRedEnvelopesDialog(this.ensurePay);

  _buildInputView(String hintTetx, TextEditingController controller) {
    return AppBgView(
      backgroundColor: COLOR.color_EEEEEE,
      height: 44.w,
      width: 332.w,
      borderRadius: BorderRadius.circular(6.w),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontSize: 14.w,
          color: COLOR.color_999999,
          fontWeight: FontWeight.w500,
        ),
        textInputAction: TextInputAction.newline,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintTetx,
          hintStyle: TextStyle(
            color: COLOR.color_999999,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 12.w,
          ),
        ),
      ),
    );
  }

  @override
  Widget build() {
    return AppBgView(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      backgroundColor: Colors.white,
      height: 414.w,
      borderRadius: Styles.borderRadius.top(12.w),
      child: Stack(
        children: [
          Column(
            children: [
              14.w.verticalSpace,
              TextView(
                text: "发红包",
                fontSize: 18.w,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
              20.w.verticalSpace,
              Align(
                alignment: Alignment.centerLeft,
                child: TextView(
                  text: "请输入红包个数",
                  fontSize: 16.w,
                  color: COLOR.color_333333,
                  fontWeight: FontWeight.w600,
                ),
              ),
              6.w.verticalSpace,
              _buildInputView("请输入红包个数，建议1-20个以内", numInputController),
              21.verticalSpace,
              Align(
                alignment: Alignment.centerLeft,
                child: TextView(
                  text: "请输入红包金币数量",
                  fontSize: 16.w,
                  color: COLOR.color_333333,
                  fontWeight: FontWeight.w600,
                ),
              ),
              6.w.verticalSpace,
              _buildInputView("请输入金币数量，建议1-200金币以内", goldNumInputController),
              15.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(
                    text: "金币余额:",
                    color: COLOR.color_FF0000,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ),
                  TextView(
                    text: "领取红包记录>",
                    color: COLOR.color_333333,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ).onOpaqueTap(() {
                    Get.toNamed(Routes.redRevelopesReceiveRecored);
                  }),
                ],
              ),
              15.verticalSpace,
              EasyButton(
                "确认支付",
                backgroundColor: COLOR.color_f50d4b,
                width: 332.w,
                height: 42.w,
                borderRadius: BorderRadius.circular(42.w / 2),
                textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500),
                onTap: () {
                  Get.back();
                  if (ensurePay == null) {
                    return;
                  }
                  ensurePay!(
                      numInputController.text, goldNumInputController.text);
                },
              ),
              16.verticalSpace,
              TextView(
                text: "温馨提示：单个红包最低金币数量1金币，最高数量200金币",
                color: COLOR.color_666666,
                fontSize: 12.w,
              )
            ],
          ),
          Positioned(
            top: 19.w,
            right: 0,
            child: ImageView(
              src: AppImagePath.chat_send_red_revelopes_dialog_close,
              width: 22.w,
              height: 22.w,
            ).onOpaqueTap(() {
              Get.back();
            }),
          )
        ],
      ),
    );
  }
}
