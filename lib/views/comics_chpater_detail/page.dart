import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class ComicsChapterDetailPage extends GetView<ComicsChapterDetailController> {
  ComicsChapterDetailPage(
      {super.key, required this.chapterId, required this.comicsId})
      : controllerTag = Utils.generateUniqueString("$comicsId$chapterId"),
        comicsDetailControllerTag =
            Utils.generateUniqueString(comicsId.toString());

  final int chapterId;
  final int comicsId;

  final String controllerTag;

  final String comicsDetailControllerTag;

  @override
  String? get tag => controllerTag;

  Widget _build2BeforeChapterWidget() {
    return GestureDetector(
      onTap: () {
        controller.go2BeforeChapter();
      },
      child: Image.asset(
        AppImagePath.icons_bg_comics_before,
        width: 76.w,
      ),
    );
  }

  Widget _build2AfterChapterWidget() {
    return GestureDetector(
      onTap: () {
        controller.go2NextChapter();
      },
      child: Image.asset(
        AppImagePath.icons_bg_comics_after,
        width: 76.w,
      ),
    );
  }

  Widget _buildChapterMenuWidget(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.showChapterList(context);
      },
      child: Image.asset(
        AppImagePath.icons_bg_comics_menu,
        width: 75.w,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Obx(() {
          return Text(controller.chapterDetail.value.chapterTitle ?? '');
        }),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: controller.chapterDetail.value.imgList?.map((img) {
                      return ImageView(
                        src: img,
                        fit: BoxFit.contain,
                      );
                    }).toList() ??
                    [],
              );
            }),
          ),
          Positioned(
              left: 0,
              bottom: 35.h,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _build2BeforeChapterWidget(),
                  _buildChapterMenuWidget(context),
                  _build2AfterChapterWidget(),
                ],
              )),
          // Positioned(right: 0, bottom: 35.h, child: _build2AfterChapterWidget())
        ],
      ),
    );
  }
}
