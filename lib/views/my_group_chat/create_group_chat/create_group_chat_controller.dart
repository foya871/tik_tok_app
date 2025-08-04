import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_picker/easy_image_picker.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/image_upload_resp_model.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/loading_dialog.dart';
import 'package:tik_tok_app/utils/logger.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/my_group_chat/my_group_chat_controller.dart';

class CreateGroupChatController extends GetxController {
  final logoPath = "".obs;
  final inputController = TextEditingController();

  Future uploadImg() async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      postUploadImg(bytes);
    }
  }

  Future postUploadImg(Uint8List bytes) async {
    showCustomDialog(Get.context!, "正在上传中,请稍候..");
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      if (resp != null) {
        logoPath.value = resp.fileName ?? "";
      }
      EasyToast.show('上传成功');
    } catch (_) {
      EasyToast.show('上传失败');
    }
    closeDialog(Get.context!);
  }

  bool createByGold() {
    createGroupChat();
    // final UserService userService = Get.find();
    // if (userService.checkGold(500)) {
    //   createGroupChat();
    return true;
    // }
    // return false;
  }

  createByVIP() {
    final UserService userService = Get.find();
    if (userService.isVIP) {
      createGroupChat();
    }
  }

  createGroupChat() {
    if (logoPath.value.isEmpty) {
      EasyToast.show('请选择群头像');
      return;
    }
    if (inputController.text.isEmpty) {
      EasyToast.show('请输入群名称');
      return;
    }
    networkForCreateGroupChat();
  }

  networkForCreateGroupChat() async {
    final result =
        await Api.createGroupChat(logoPath.value, inputController.text);
    if (result) {
      EasyToast.show('创建成功');
      final MyGroupChatController controller = Get.find();
      controller.refreshController.callRefresh();
      final CommunityPageController communityPageController = Get.find();
      communityPageController.getChatRoomList();
      Get.back();
    }
  }
}
