/*
 * @Author: guotengda 13633825326@163.com
 * @Date: 2025-03-18 11:06:46
 * @LastEditors: guotengda 13633825326@163.com
 * @LastEditTime: 2025-03-18 12:26:13
 * @FilePath: /tik_tok_app/lib/views/mine/login_register/register_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/http/api/login.dart';
import 'package:tik_tok_app/model/user/user_info_model.dart';
import 'package:tik_tok_app/views/mine/login_register/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends AuthController {
  // 新增字段
  TextEditingController confirmPasswordController = TextEditingController();

  register() {
    final account = accountController.text.trim();
    final password = passwordController.text.trim();
    final repassword = confirmPasswordController.text.trim();

    final result = validateAccount(account);
    if (result != null) {
      showToast(result);
      return;
    }

    final validatePasswordResult = validatePassword(password);
    if (validatePasswordResult != null) {
      showToast(validatePasswordResult);
      return;
    }

    if (password != repassword) {
      showToast("两次密码输入不一致");
      return;
    }

    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.userRegisterLogin(
                  isRegister: true, account: account, password: password)
              .then((response) {
            if (response is UserInfo) {
              showToast("注册成功");
              storageService.setToken(response.token!);
              Get.until((route) => route.isFirst);
            }
          });
        });
  }

  @override
  void onClose() {
    confirmPasswordController.dispose();
    super.onClose();
  }
}
