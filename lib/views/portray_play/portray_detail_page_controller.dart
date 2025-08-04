import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../components/easy_toast.dart';
import '../../components/popup/dialog/future_loading_dialog.dart';
import '../../http/api/api.dart';
import '../../model/picture_detail_model/picture_detail_model.dart';
import '../../repositories/picture.dart';
import '../../services/user_service.dart';
import '../../utils/file_downloader.dart';
import '../../utils/logger.dart';

class PortrayDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  int portrayPicId = 0;
  var detail = PictureDetailModel();

  final userInfo = Get.find<UserService>();

  final PageController pageController = PageController();
  var currentPage = 0.obs;

  PortrayDetailPageController();

  @override
  void onInit() {
    initDetail();
    super.onInit();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> initDetail() async {
    portrayPicId = int.tryParse(Get.parameters['portrayPicId'] ?? '') ?? 0;

    final result =
        await PictureRepositoryImpl().fetchPictureDetailById(portrayPicId);
    detail = result;
    update();
  }

  Future<void> downloadPic(String picUrl) async {
    final result = await FutureLoadingDialog.progress(
      (_) => filedownloader.downloadMediaToGallery(
        picUrl,
        onProgress: _.updateProgress,
      ),
      tips: '下载中...',
    ).show();
    if (result == null || result == FileDownloaderResult.fail) {
      EasyToast.show('保存失败');
      return;
    } else {
      logger.d('broswer downloading...');
    }
  }

  /// api/portray/favoritePicture
  Future<void> favoritePicInfo(bool favorite) async {
    final result = await FutureLoadingDialog.progress(
      (_) => Api.favoritePicture(
        portrayPicId: detail.portrayPicId ?? 0,
        favorite: favorite,
      ),
      tips: '收藏中...',
    ).show();
    if (result == null || result == FileDownloaderResult.fail) {
      EasyToast.show('收藏失败');
      return;
    } else {
      detail.favorite = favorite;
      if (favorite) {
        detail.favoritesNum = (detail.favoritesNum ?? 0) + 1;
      } else {
        detail.favoritesNum = (detail.favoritesNum ?? 0) - 1;
      }
      update();
      logger.d('broswer downloading...');
    }
  }
}
