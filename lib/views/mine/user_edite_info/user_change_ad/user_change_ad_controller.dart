import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/image_picker/easy_image_picker.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/image_upload_resp_model.dart';
import '../../../../utils/loading_dialog.dart';
import '../../../../utils/logger.dart';

class UserChangeAdController extends GetxController {
  TextEditingController adController = TextEditingController();
  RxString imgPath = ''.obs;

  saveData() async {
    if (imgPath.value.isEmpty) {
      EasyToast.show('请添加广告图片');
      return;
    } else if (adController.text.isEmpty) {
      EasyToast.show('请添加广告链接地址');
      return;
    }
    showCustomDialog(Get.context!, "操作中...");
    final resp = await Api.changeBloggerAd(
        adImage: imgPath.value, adJump: adController.text);
    if (resp is Map<String, dynamic>) {
      EasyToast.show('添加成功');
      Get.back();
    } else {
      EasyToast.show('添加失败');
    }
    closeDialog(Get.context!);
  }

  ///上传图片
  Future changeAdImage() async {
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
        final result = resp.fileName;
        imgPath.value = result!;
        EasyToast.show('上传成功');
      }
    } catch (_) {
      EasyToast.show('上传失败');
    }
    closeDialog(Get.context!);
  }
}
