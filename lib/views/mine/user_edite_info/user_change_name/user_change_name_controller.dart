import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../services/user_service.dart';

class UserChangeNameController extends GetxController {
  TextEditingController nameController = TextEditingController();
  // FocusNode nameNode = FocusNode();
  final us = Get.find<UserService>();
  @override
  void onInit() {
    nameController.text = us.user.nickName ?? "";
    super.onInit();
  }

  saveData() async {
    String name = nameController.text;
    if (name.isEmpty) {
      EasyToast.show('请输入昵称');
      return;
    }
    // SmartDialog.showLoading(msg: '操作中...');
    // final s = await Api.usermodifyInfo(nickName: name);
    // if (s is UserInfo == false) {
    //   SmartDialog.dismiss();
    //   return;
    // } else {
    //   final userService = Get.find<UserService>();
    //   await userService.updateAPIUserInfo();
    //   SmartDialog.dismiss();
    //   Get.back();
    // }
  }

  @override
  void onReady() {
    // nameNode.requestFocus();
    super.onReady();
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
