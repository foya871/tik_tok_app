/*
 * @Author: guotengda 13633825326@163.com
 * @Date: 2025-03-18 10:17:24
 * @LastEditors: guotengda 13633825326@163.com
 * @LastEditTime: 2025-03-18 22:57:45
 * @FilePath: /tik_tok_app/lib/views/mine/login_register/auth_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
// base_auth_controller.dart
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class AuthController extends GetxController {
  TextEditingController accountController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  RegExp accountRegExp = RegExp(r'^[a-zA-Z0-9]{6,20}$');
  RegExp passwordRegExp = RegExp(r'^[a-zA-Z0-9!@#$%^&*()=-_.+]{6,20}$');

  String email = "tiktok2016@gmail.com";

  String? validateAccount(String value) {
    if (value.isEmpty) return "账号不能为空！";
    if (value.length > 8) return "账号名称最多8位";
    if (value.length < 6) return "请输入最少6位数字母或者数字！";
    if (!accountRegExp.hasMatch(value)) return "账号只能包含字母、数字、下划线和短横线！";
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) return "密码不能为空！";
    if (value.length < 6) return "请输入密码 最少6位字符！";
    if (!passwordRegExp.hasMatch(value)) return "密码必须包含至少一个字母和一个数字！";
    return null;
  }

  @override
  void onClose() {
    accountController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
