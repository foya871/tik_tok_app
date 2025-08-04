import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/services/user_service.dart';

class MyContactPageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController phoneController = TextEditingController();

  ///保存联系方式
  saveContact() {
    String phone = phoneController.text.trim();
    if (phone.isEmpty) {
      showToast("手机号码不能为空！");
      return;
    }
    LoadingView.singleton.wrapWidget(
        context: Get.context!,
        asyncFunction: () async {
          Api.modifyUserPhoneNumber(contactInformation: phone).then((response) {
            if (response) {
              Get.back();
            }
          });
        });
  }
}
