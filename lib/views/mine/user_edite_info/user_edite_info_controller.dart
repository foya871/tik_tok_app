import 'dart:typed_data';

import 'package:get/get.dart';

import '../../../components/easy_toast.dart';
import '../../../components/image_picker/easy_image_picker.dart';
import '../../../http/service/api_service.dart';
import '../../../model/image_upload_resp_model.dart';
import '../../../routes/routes.dart';
import '../../../services/user_service.dart';
import '../../../utils/loading_dialog.dart';
import '../../../utils/logger.dart';

class UserEditeInfoController extends GetxController {
  final userService = Get.find<UserService>();
  var avatarPath = "".obs;
  var bgPath = ''.obs;
  var cityName = ''.obs;

  @override
  void onReady() {
    bgPath.value =
        userService.user.bgImg!.isNotEmpty ? userService.user.bgImg! : '';
    avatarPath.value =
        userService.user.logo!.isNotEmpty ? userService.user.logo! : '';
    cityName.value =
        userService.user.cityName!.isNotEmpty ? userService.user.cityName! : '';
    super.onReady();
  }

  @override
  onClose() {
    userService.updateAPIUserInfo();
  }

  onClick(String title) async {
    switch (title) {
      case '更换头像':
        uploadImg(1);
        break;
      case '更换背景':
        uploadImg(2);
        break;
      case '名字':
        Get.toNamed(Routes.myChangeName);
        break;
      case '个人简介':
        Get.toNamed(Routes.myChangesign,
            arguments: {'sign': userService.user.personSign!});
        break;
      case '选择城市':
        break;
      case '广告图':
        Get.toNamed(Routes.myChangeAdimg);
        break;
      default:
        break;
    }
  }

  //更换头像背景
  ///上传图片
  ///[type] 1:头像 2:背景
  Future uploadImg(int type) async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      postUploadImg(bytes, type);
    }
  }

  Future postUploadImg(Uint8List bytes, int type) async {
    showCustomDialog(Get.context!, "正在上传中,请稍候..");
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      if (resp != null) {
        final result = resp.fileName;
        try {
          if (type == 1) {
            // await Api.usermodifyInfo(logo: result);
            // avatarPath.value = result ?? "";
          } else {
            // await Api.usermodifyInfo(bgImg: result);
            // bgPath.value = result ?? "";
          }
        } catch (e) {
          if (e is Map) {}
        }
      }
      EasyToast.show('上传成功');
    } catch (_) {
      EasyToast.show('上传失败');
    }
    closeDialog(Get.context!);
  }
}
