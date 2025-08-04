import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_picker/easy_image_picker.dart';
import 'package:tik_tok_app/model/image_upload_resp_model.dart';
import 'package:tik_tok_app/utils/loading_dialog.dart';
import 'package:tik_tok_app/utils/logger.dart';

import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/advertisements/app_update.dart';
import '../../../routes/routes.dart';
import '../../../services/app_service.dart';
import '../../../services/user_service.dart';
import '../../../utils/ad_jump.dart';

class SettingController extends GetxController {
  var imageCachesize = "0.0 M".obs;
  var version = '已是最新版本'.obs;
  var avatarPath = ''.obs;
  TextEditingController usernameController = TextEditingController();
  var autoPlay = false.obs; // 1为开启 2为关闭
  String? downloadLink;
  final userService = Get.find<UserService>();
  var cityName = ''.obs;
  String cityValue = '';
  String cityCode = '';
  String provinceName = '';
  String provinceCode = '';
  FocusNode nickNameFocusNode = FocusNode();
  @override
  void onInit() {
    super.onInit();

    avatarPath.value = userService.user.logo ?? '';
    // 1为开启 2为关闭
    autoPlay.value = userService.user.autoplayStatus == 1;
    usernameController.text = userService.user.nickName ?? '游客0000';
    cityName.value =
        userService.user.cityName!.isEmpty ? '未选择' : userService.user.cityName!;
    cityValue = userService.user.cityName!;
    cityCode = userService.user.cityCode!;
    provinceCode = userService.user.provinceCode!;
    provinceName = userService.user.provinceName!;
    getImageCacheSize();
    getVesionInfo();
  }

  // 保存用户信息
  saveUserInfo() async {
    logger.d('saveUserInfo');
    if (usernameController.text.isEmpty) {
      showToast('昵称不能为空');
      return;
    }
    SmartDialog.showLoading(msg: '操作中...');
    final result = await Api.usermodifyInfo(
        autoplayStatus: autoPlay.value ? 1 : 2,
        logo: avatarPath.value,
        cityCode: cityCode,
        cityName: cityValue,
        provinceCode: provinceCode,
        provinceName: provinceName,
        nickName: usernameController.text.trim(),
        userId: userService.user.userId!);
    SmartDialog.dismiss();
    if (result) {
      showToast('保存成功');
      Get.back();
      return;
    } else {
      showToast('保存失败');
    }
  }

  @override
  onClose() {
    nickNameFocusNode.unfocus();
    usernameController.dispose();
  }

  onClick(String title) async {
    nickNameFocusNode.unfocus();
    switch (title) {
      case '更换头像':
        uploadImg();
        break;
      case 'switch':
        autoPlay.value = !autoPlay.value;
        break;
      case '检查更新':
        if (version.value == '已是最新版本') {
          showToast('已经是最新版本');
          return;
        } else {
          final landUrl = Get.find<AppService>().androidLandURL ?? '';
          if (landUrl.isNotEmpty) {
            jumpExternalAddress(landUrl, null);
            return;
          }

          ///优先跳转落地页链接没取到才跳转这个link
          final link = downloadLink ?? '';
          if (link.isNotEmpty) {
            jumpExternalAddress(link, null);
          }
        }
        break;
      case '选择城市':
        final result = await Get.toNamed(Routes.selectCity);
        logger.d(result);
        if (result is Map) {
          cityName.value = result['cityName'];
          cityValue = result['cityName'];
          cityCode = result['cityCode'];
          provinceName = result['provinceName'];
          provinceCode = result['provinceCode'];
        }
        break;
      default:
        break;
    }
  }

  ///清除缓存
  Future<void> clearCache() async {
    SmartDialog.showLoading(msg: '清理中...');
    ImageCache imageCache = PaintingBinding.instance.imageCache;
    imageCache.clear();
    await Future.delayed(const Duration(seconds: 1), () {
      SmartDialog.dismiss();
    });
    showToast('清除缓存成功');
    getImageCacheSize();
  }

  ///获取图片缓存大小
  getImageCacheSize() async {
    ImageCache? imageCache = PaintingBinding.instance.imageCache;
    int byte = imageCache.currentSizeBytes;
    if (byte >= 0 && byte < 1024) {
      imageCachesize.value = '$byte B';
    }
    if (byte >= 1024 && byte < 1024 * 1024) {
      double size = (byte * 1.0 / 1024);
      String sizeStr = size.toStringAsFixed(2);
      imageCachesize.value = '$sizeStr KB';
    } else {
      double size = (byte * 1.0 / 1024) / 1024;
      String sizeStr = size.toStringAsFixed(2);
      imageCachesize.value = '$sizeStr MB';
    }
  }

  ///获取版本信息
  getVesionInfo() async {
    AppUpdateModel? versionModel = await checkVersion();
    if (versionModel != null) {
      version.value = '新版本${versionModel.versionNum}';
      return;
    } else {
      version.value = '已是最新版本';
    }
  }

  Future<AppUpdateModel?> checkVersion() async {
    if (!kIsWeb) {
      try {
        final versionModel = await httpInstance.get<AppUpdateModel>(
            url: 'sys/version/update', complete: AppUpdateModel.fromJson);
        if (versionModel is AppUpdateModel &&
            versionModel.hasNewVersion == true) {
          downloadLink = versionModel.link;
          return versionModel;
        }
        return null;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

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
        final result = resp.fileName;
        avatarPath.value = result ?? "";
      }
      EasyToast.show('上传成功');
    } catch (_) {
      EasyToast.show('上传失败');
    }
    closeDialog(Get.context!);
  }
}
