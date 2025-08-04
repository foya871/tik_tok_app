import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/comics_chapter_list_bottom_sheet/comics_chapter_list_bottom_sheet.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';
import 'package:tik_tok_app/model/comics_detail_model/comics_detail_model.dart';
import 'package:tik_tok_app/routes/routes.dart';

class ComicsDetailController extends GetxController {
  ComicsDetailController({required this.comicsId});

  final int comicsId;

  final Rxn<ComicsDetailModel> comicsDetail = Rxn<ComicsDetailModel>();

  // final RxList<ComicsCellModel> recComics = RxList<ComicsCellModel>([]);

  final PagingController<int, ComicsCellModel> recComicsPagingController =
      PagingController<int, ComicsCellModel>(firstPageKey: 0);

  int get lastReadChapterId =>
      comicsDetail.value?.lastReadChapterId ??
      comicsDetail.value?.chapterList?.first.chapterId ??
      -1;

  void _initComicsDetail() async {
    final response = await httpInstance.get<ComicsDetailModel>(
        url: "comics/base/info",
        queryMap: {
          "comicsId": comicsId,
        },
        complete: ComicsDetailModel.fromJson);
    comicsDetail.value = response ?? ComicsDetailModel();
  }

  Future<void> _initRecComics() async {
    final recResp = await httpInstance.get<ComicsCellModel>(
        url: 'comics/base/getRec',
        queryMap: {'comicsId': comicsId},
        complete: ComicsCellModel.fromJson);
    // recComics.value = recResp ?? [];
    recComicsPagingController.appendLastPage(recResp ?? []);
  }

  void startRead() {
    if (comicsDetail.value?.chapterList?.isEmpty ?? true) {
      return;
    }

    var chapterId = comicsDetail.value?.lastReadChapterId ??
        comicsDetail.value?.chapterList?.first.chapterId;

    if (chapterId == null) {
      return;
    }

    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: chapterId);

    // Get.toComicsChapterDetailByChapterId(
    //     comicsId: comicsId, chapterId: chapterId);
  }

  Future likeSubmit() async {
    // comics/book/submit
    await httpInstance.post(
        url: 'comics/like/submit',
        body: {'comicsId': comicsId, 'isLike': !comicsDetail.value!.isLike!});

    comicsDetail.value =
        comicsDetail.value!.copyWith(isLike: !comicsDetail.value!.isLike!);
  }

  void showComicsChapterListBottomSheet(
      int lastReadChapterId, BuildContext context) async {
    final result = await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: Get.height * 0.5),
        backgroundColor: const Color(0xff161824),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        builder: (BuildContext context) {
          return ComicsChapterListBottomSheetWidget(
            comicsId: comicsId,
            isEnd: comicsDetail.value?.isEnd ?? false,
            chapterNewNum: comicsDetail.value?.chapterNewNum ?? 0,
            chapterList: comicsDetail.value?.chapterList ?? [],
            lastReadChapterId: lastReadChapterId,
          );
        });

    if (result != null) {
      Get.toComicsChapterDetailByChapterId(
          comicsId: comicsId, chapterId: result);
    }
  }

  void updateComicsDetail() {
    _initComicsDetail();
  }

  @override
  void onInit() {
    super.onInit();
    _initComicsDetail();
    _initRecComics();
    // scrollController1.addListener(() {
    //   onScroll();
    // });
  }
}
