import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/comics_cell/widget.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/comics/comics_details.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class ComicsDetailPage extends GetView<ComicsDetailController> {
  const ComicsDetailPage({super.key, required this.comicsId});

  final int comicsId;

  @override
  String? get tag => Utils.generateUniqueString("$comicsId");

  Widget _buildStartReadButton() {
    return GestureDetector(
      onTap: controller.startRead,
      child: Container(
        color: Colors.white.withValues(alpha: 0.1),
        child: Padding(
          padding: EdgeInsets.only(bottom: kIsWeb ? 15.h : 0),
          child: Container(
            height: 50.h,
            alignment: Alignment.center,
            child: Text(
              "开始阅读",
              style: TextStyle(
                  fontSize: 15.w,
                  color: const Color(0xfffb2d45),
                  fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        Obx(() {
          return ImageView(
            src: controller.comicsDetail.value?.backImg ?? "",
            width: 1.sw,
            height: 180.h,
            fit: BoxFit.cover,
          );
        }),
        Positioned(
            left: 15.w,
            bottom: 10.h,
            right: 15.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() {
                  var end = controller.comicsDetail.value?.isEnd == true
                      ? "已完结"
                      : "连载中";
                  var num = controller.comicsDetail.value?.chapterNewNum ?? 0;
                  var likeNum = controller.comicsDetail.value?.fakeLikes ?? 0;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.comicsDetail.value?.comicsTitle ?? "",
                        style: TextStyle(
                            fontSize: 18.w,
                            color: Colors.white,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      Text(
                        "$end｜共$num话｜$likeNum次收藏",
                        style: TextStyle(fontSize: 12.w, color: Colors.white),
                      ),
                    ],
                  );
                }),
                GestureDetector(
                  onTap: () => controller.likeSubmit(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Obx(() => Image.asset(
                            controller.comicsDetail.value?.isLike == true
                                ? AppImagePath.icons_ic_comics_like
                                : AppImagePath.icons_ic_comics_like_0,
                            width: 22.r,
                          )),
                      SizedBox(
                        height: 8.h,
                      ),
                      Text(
                        "收藏",
                        style: TextStyle(fontSize: 13.w, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ))
      ],
    );
  }

  Widget _buildChapterHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(() => Text(
                controller.comicsDetail.value?.isEnd == true ? "已完结" : "连载中",
                style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w500),
              )),
          GestureDetector(
            onTap: () {
              controller.showComicsChapterListBottomSheet(
                  controller.lastReadChapterId, context);
              // DialogUtils.showComicsChapterSheet(
              //         context,
              //         state.comicDetail.value.chapterList ?? [],
              //         state.selectIndex.value)
              //     .then((index) {
              //   if (index != null) {
              //     state.selectIndex.value = index;
              //     Get.toNamed(Routes.comicChapter,
              //         arguments: state
              //             .comicDetail.value.chapterList?[index]);
              //   }
              // });
            },
            child: Row(
              children: [
                Obx(() {
                  return Text(
                    "更新至${controller.comicsDetail.value?.chapterNewNum ?? 0}话",
                    style: TextStyle(
                      fontSize: 13.w,
                    ),
                  );
                }),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 13.r,
                  color: const Color(0xffffffff),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildChapterItem({
    required int chapterNum,
    required int chapterId,
  }) {
    // var selected = state.comicDetail.value.chapterList?.indexOf(item) ==
    //     state.selectIndex.value;
    return GestureDetector(
        onTap: () {
          Get.toComicsChapterDetailByChapterId(
              comicsId: comicsId, chapterId: chapterId);
        },
        child: Obx(() => Container(
              decoration: BoxDecoration(
                  color: controller.lastReadChapterId == chapterId
                      ? const Color(0xfff50d4b)
                      : const Color(0xffffffff).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.all(Radius.circular(5.r))),
              width: 42.w,
              height: 30.h,
              alignment: Alignment.center,
              child: Text(
                "$chapterNum",
                style: TextStyle(
                  fontSize: 15.w,
                ),
              ),
            )));
  }

  Widget _buildChapterList() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Obx(() {
        var list = (controller.comicsDetail.value?.chapterList?.length ?? 0) > 6
            ? controller.comicsDetail.value?.chapterList?.sublist(0, 6)
            : controller.comicsDetail.value?.chapterList;
        return Wrap(
          spacing: 15.w,
          children: list
                  ?.map((item) => buildChapterItem(
                        chapterNum: item.chapterNum ?? 0,
                        chapterId: item.chapterId ?? 0,
                      ))
                  .toList() ??
              [],
        );
      }),
    );
  }

  Widget _buildRecComics() {
    return PagedMasonryGridView.count(
      crossAxisCount: 3,
      pagingController: controller.recComicsPagingController,
      padding: EdgeInsets.only(
        left: 14.w,
        right: 14.w,
        bottom: 30.w,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10.w,
      crossAxisSpacing: 10.w,
      builderDelegate: PagedChildBuilderDelegate<ComicsCellModel>(
        itemBuilder: (context, item, index) => ComicsCellWidget(
            comicsId: item.comicsId ?? 0,
            comicsTitle: item.comicsTitle ?? "",
            isEnd: item.isEnd ?? false,
            coverImg: item.coverImg ?? "",
            isWatched: item.watched ?? false),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        extendBodyBehindAppBar: true,
        // backgroundColor: ColorX.color_FaFaFa,
        body: Column(
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Text(
                      "详情",
                      style: TextStyle(
                          fontSize: 15.w, fontWeight: FontWeight.w500),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Obx(() => Text(
                          controller.comicsDetail.value?.info ?? "",
                          style: TextStyle(
                            fontSize: 13.w,
                          ),
                        )),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  _buildChapterHeader(context),
                  SizedBox(
                    height: 10.h,
                  ),
                  _buildChapterList(),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "猜你喜欢",
                          style: TextStyle(
                              fontSize: 15.w, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  _buildRecComics(),
                ],
              ),
            )),
            _buildStartReadButton(),
          ],
        ));
  }
}
