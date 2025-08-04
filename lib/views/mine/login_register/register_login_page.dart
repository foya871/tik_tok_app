import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/views/mine/login_register/register_login_page_controller.dart';

import '../../../components/app_bg_image_button_view.dart';
import '../../../components/text_field_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';

class RegisterLoginPage extends GetView<RegisterLoginPageController> {
  const RegisterLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "登录/注册",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
        iconTheme: const IconThemeData(color: COLOR.white),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 40.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 40.w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextView(
                      text: "账号",
                      color: COLOR.white,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  //输入账号
                  SizedBox(
                    width: double.infinity,
                    height: 40.w,
                    child: TextFieldView(
                      controller: controller.accountTextEditingController,
                      hintText: "请输入最少6位数账号/手机号",
                      textColor: COLOR.white,
                      hintTextStyle:
                          TextStyle(color: COLOR.white_60, fontSize: 14.w),
                      fontSize: 14.w,
                      isFilled: false,
                      inputType: TextInputType.emailAddress,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            controller.accountRegExp),
                      ],
                      fillColor: COLOR.transparent,
                      border: InputBorder.none,
                    ),
                  ),
                  const Divider(
                    color: COLOR.white_20,
                    thickness: 1,
                  ),
                  SizedBox(height: 26.w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextView(
                      text: "密码",
                      color: COLOR.white,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  //输入密码
                  SizedBox(
                    width: double.infinity,
                    height: 40.w,
                    child: TextFieldView(
                      controller: controller.passwordTextEditingController,
                      obscureText: true,
                      hintText: "请输入密码 最少6位字符",
                      textColor: COLOR.white,
                      hintTextStyle:
                          TextStyle(color: COLOR.white_60, fontSize: 14.w),
                      fontSize: 14.w,
                      inputType: TextInputType.visiblePassword,
                      isFilled: false,
                      maxLines: 1,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            controller.passwordRegExp),
                      ],
                      fillColor: COLOR.transparent,
                      border: InputBorder.none,
                    ),
                  ),
                  const Divider(
                    color: COLOR.white_20,
                    thickness: 1,
                  ),
                  SizedBox(height: 46.h),
                  //注册登陆
                  _buildRegisterLoginView(),
                  SizedBox(height: 43.h),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextView(
                      text: "温馨提示：",
                      color: COLOR.white,
                      fontSize: 14.w,
                    ),
                  ),
                  SizedBox(height: 12.w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        style: TextStyle(
                            color: Colors.white, fontSize: 12.w), // 默认白色
                        children: const [
                          TextSpan(
                            text: '1.账号密码必须是6位以上的字母加数字组合\n',
                          ),
                          TextSpan(
                            text: '2.请务必记住自己的账号密码，不提供密码修改和找回\n',
                          ),
                          TextSpan(
                            text: '3.请勿把账号分享给别人，如遗失账号平台概不负责',
                            style: TextStyle(color: COLOR.color_f50d4b), // 红色高亮
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  _buildRegisterLoginView() {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => controller.register(),
            child: Container(
              width: double.infinity,
              height: 44.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.w),
                border: Border.all(
                  width: 1.w,
                  color: COLOR.color_f50d4b,
                ),
              ),
              alignment: Alignment.center,
              child: TextView(
                text: "注册",
                fontSize: 15.w,
                color: COLOR.color_f50d4b,
              ),
            ),
          ),
        ),
        SizedBox(width: 30.w),
        Expanded(
          child: InkWell(
            onTap: () => controller.login(),
            child: AppBgImageButtonView(
              width: double.infinity,
              height: 44.w,
              imageBg: AppImagePath.mine_mine_button_bg,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(6.w),
            ),
          ),
        ),
      ],
    );
  }
}
