import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/common_permission_alert.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/service/api_code.dart';
import 'package:tik_tok_app/http/service/api_error_code_wrap.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/comics_chapter_detail_model/comics_chapter_detail_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/comics_detail/controller.dart';

class ComicsChapterDetailController extends GetxController {
  final int chapterId;
  final int comicsId;

  ComicsChapterDetailController(
      {required this.chapterId, required this.comicsId})
      : comicsDetailControllerTag =
            Utils.generateUniqueString(comicsId.toString());

  final String comicsDetailControllerTag;

  final Rx<ComicsChapterDetailModel> chapterDetail =
      Rx<ComicsChapterDetailModel>(ComicsChapterDetailModel());

  Future<void> buyChapter() async {
    try {
      await httpInstance.post(url: 'comics/base/tran/pur/comics', body: {
        'chapterId': chapterId,
      });
      getChapterDetail();
      Get.find<UserService>().updateAPIAssetsInfo();
    } catch (e) {
      final code = ApiErrorWrap.wrap(e).code ?? 0;
      if (code == ApiCode.goldLack) {
        permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
            okAction: () {
          // Get.toNamed(Routes.recharge);
          Get.toWallet();
        });
      }
    }
  }

  Future<void> getChapterDetail() async {
    try {
      ComicsChapterDetailModel? response =
          await httpInstance.get<ComicsChapterDetailModel>(
              url: "comics/base/chapterInfo",
              queryMap: {
                "chapterId": chapterId,
              },
              complete: ComicsChapterDetailModel.fromJson);

      if (response != null) {
        chapterDetail.value = response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void go2BeforeChapter() {
    final chapterList =
        Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
            .comicsDetail
            .value
            ?.chapterList;
    if (chapterList == null || chapterList.isEmpty) {
      return;
    }

    final currentChapterIndex =
        chapterList.indexWhere((element) => element.chapterId == chapterId);
    if (currentChapterIndex == -1) {
      return;
    }
    if (currentChapterIndex == 0) {
      EasyToast.show('当前为第一话');
      return;
    }
    final beforeChapterId = chapterList[currentChapterIndex - 1].chapterId;
    if (beforeChapterId == null) {
      return;
    }
    debugPrint("beforeChapterId: $beforeChapterId");
    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: beforeChapterId);
  }

  void go2NextChapter() {
    final chapterList =
        Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
            .comicsDetail
            .value
            ?.chapterList;
    if (chapterList == null || chapterList.isEmpty) {
      return;
    }
    final currentChapterIndex =
        chapterList.indexWhere((element) => element.chapterId == chapterId);
    if (currentChapterIndex == -1) {
      return;
    }
    if (currentChapterIndex == chapterList.length - 1) {
      EasyToast.show('当前为最后一话');
      return;
    }
    final nextChapterId = chapterList[currentChapterIndex + 1].chapterId;
    if (nextChapterId == null) {
      return;
    }
    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: nextChapterId);
  }

  void showChapterList(BuildContext context) {
    Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
        .showComicsChapterListBottomSheet(chapterId, context);
  }

  @override
  void onInit() {
    super.onInit();
    getChapterDetail();
    Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
        .updateComicsDetail();
  }
}
