import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';

class UserEditeSignController extends GetxController {
  TextEditingController signController = TextEditingController();
  final RxInt charCount = 0.obs;

  @override
  void onReady() {
    // 监听文本变化
    signController.addListener(() {
      charCount.value = signController.text.length;
    });
    signController.text = Get.arguments['sign'];
    super.onReady();
  }

  saveData() async {
    String sign = signController.text;
    if (sign.isEmpty) {
      EasyToast.show('请输入简介');
      return;
    }
    // SmartDialog.showLoading(msg: '操作中...');
    // final s = await Api.usermodifyInfo(personSign: sign);
    // if (s is UserInfo == false) {
    //   SmartDialog.dismiss();
    //   return;
    // } else {
    // final userService = Get.find<UserService>();
    // await userService.updateAPIUserInfo();
    // final mineController = Get.find<MinePageController>();
    // mineController.caluPersonlSignHight(userService.user);
    // SmartDialog.dismiss();
    // Get.back();
    // }

    // Get.back(result: sign);
  }

  @override
  void onClose() {
    signController.dispose();
    super.onClose();
  }
}
