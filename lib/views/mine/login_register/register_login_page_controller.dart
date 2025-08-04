import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/user/user_info_model.dart';
import '../../../services/storage_service.dart';
import '../../../services/user_service.dart';
import '../../../utils/loading_dialog.dart';

class RegisterLoginPageController extends GetxController {
  final storageService = Get.find<StorageService>();

  TextEditingController accountTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();

  RegExp accountRegExp = RegExp(r'^[a-zA-Z0-9_-]*$');
  RegExp passwordRegExp = RegExp(r'^[a-zA-Z0-9!@#$%^&*()=-_.+]*$');

  String account = "";
  String password = "";

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  void initDatas() {}

  register() {
    if (!check()) {
      return;
    }
    userRegisterLogin(true);
  }

  login() {
    if (!check()) {
      return;
    }
    userRegisterLogin(false);
  }

  bool check() {
    account = accountTextEditingController.text.trim();
    if (account.isEmpty) {
      showToast("账号不能为空！");
      return false;
    }
    if (account.length < 6) {
      showToast("请输入最少6位数账号/手机号！");
      return false;
    }
    if (!accountRegExp.hasMatch(account)) {
      showToast("账号只能包含字母、数字、下划线和短横线！");
      return false;
    }
    password = passwordTextEditingController.text.trim();
    if (password.isEmpty) {
      showToast("密码不能为空！");
      return false;
    }
    if (password.length < 6) {
      showToast("请输入密码 最少6位字符！");
      return false;
    }
    if (!passwordRegExp.hasMatch(password)) {
      showToast("密码必须包含至少一个字母和一个数字！");
      return false;
    }
    return true;
  }

  userRegisterLogin(bool isRegister) async {
    if (isRegister &&
        Get.find<UserService>().user.account?.isNotEmpty == true) {
      ///登录过后就不允许注册了
      showToast('您已经绑定了账户了,不允许再注册!');
    }
    try {
      showCustomDialog(Get.context!, isRegister ? "注册中,请稍候..." : "登录中,请稍候...");
      UserInfo? response = await Api.userRegisterLogin(
          isRegister: isRegister, account: account, password: password);
      if (response != null) {
        showToast(isRegister ? "注册成功" : "登录成功");
        final token = response.token ?? '';
        if (token.isNotEmpty) Get.find<StorageService>().setToken(token);
        Get.find<UserService>().updateAPIUserInfo();

        Get.back();
      }
    } catch (e) {
      showToast(isRegister ? "注册失败" : "登录失败");
      // logger.e(e);
    } finally {
      closeDialog(Get.context!);
    }
  }
}
