import 'package:tik_tok_app/components/rich_text_view.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/views/mine/login_register/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

  _buildTextFieldView(
      TextEditingController controller,
      String hintText,
      TextInputType inputType,
      List<TextInputFormatter> inputFormatters,
      bool obscureText) {
    return AppBgView(
      height: 44.w,
      backgroundColor: COLOR.color_222222,
      radius: 5.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextField(
        obscureText: obscureText,
        controller: controller,
        style: TextStyle(color: COLOR.white, fontSize: 13.w),
        keyboardType: inputType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: COLOR.color_999999, fontSize: 14.w),
          border: InputBorder.none,
        ),
      ),
    );
  }

  _buildTipView() {
    return RichTextView(
      text: """
1 请记住自己的账号密码
2 不提供密码修改服务
3 不提供密码找回功能
4 牢记邮箱${controller.email} 回家永不迷路，发送任
意文字到邮箱即可获取最新下载链接！
""",
      style: TextStyle(
          height: 1.77,
          fontSize: 12.w,
          color: COLOR.color_9B9B9B,
          letterSpacing: 0.5),
      highlightStyle:
          TextStyle(height: 1.77, fontSize: 12.w, color: COLOR.color_FAA100),
      specifyTexts: [controller.email],
    ).padding(EdgeInsets.only(right: 3.w));
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        57.verticalSpace,
        TextView(
          text: '注册账号',
          fontSize: 20.w,
          color: COLOR.white,
          fontWeight: FontWeight.w500,
        ),
        28.verticalSpace,
        _buildTextFieldView(
          controller.accountController,
          "请输入账号名称（最多8位）",
          TextInputType.emailAddress,
          [
            FilteringTextInputFormatter.allow(controller.accountRegExp),
            LengthLimitingTextInputFormatter(8)
          ],
          false,
        ),
        30.verticalSpace,
        _buildTextFieldView(
          controller.passwordController,
          "请输入密码",
          TextInputType.visiblePassword,
          [
            FilteringTextInputFormatter.allow(controller.passwordRegExp),
            LengthLimitingTextInputFormatter(20)
          ],
          true,
        ),
        30.verticalSpace,
        _buildTextFieldView(
          controller.confirmPasswordController,
          "请再次输入密码",
          TextInputType.visiblePassword,
          [
            FilteringTextInputFormatter.allow(controller.passwordRegExp),
            LengthLimitingTextInputFormatter(20)
          ],
          true,
        ),
        39.verticalSpace,
        AppBgView(
            height: 40.w,
            backgroundColor: COLOR.color_ff004e,
            radius: 4.w,
            onTap: controller.register,
            child: TextView(
              text: '注册',
              color: COLOR.white,
              fontSize: 15.w,
            )),
        16.verticalSpace,
        Align(
          alignment: Alignment.center,
          child: const TextView(
            text: "没有账号，去登录>",
            color: COLOR.color_999999,
            fontSize: 13,
          ).onTap(() {
            Get.toNamed(Routes.login);
          }),
        ),
        22.verticalSpace,
        TextView(text: "温馨提示：", fontSize: 12.w, color: COLOR.color_9B9B9B),
        10.verticalSpace,
        _buildTipView()
      ],
    ).paddingHorizontal(14.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBar(
        backgroundColor: COLOR.color_161616,
      ),
      body: _buildBodyView(),
    );
  }
}
