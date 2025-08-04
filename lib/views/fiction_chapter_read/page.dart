import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class FictionChapterReadPage extends GetView<FictionChapterReadController> {
  const FictionChapterReadPage(
      {super.key, required this.fictionId, required this.chapterId});

  final int fictionId;
  final int chapterId;

  @override
  String get tag => Utils.generateUniqueString("$fictionId$chapterId");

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
    return const SizedBox(
      width: 1,
    );
    // return GestureDetector(
    //   onTap: () {
    //     // controller.showChapterList(context);
    //   },
    //   child: Image.asset(
    //     AppImagePath.icons_bg_comics_menu,
    //     width: 75.w,
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: Obx(() => Text(controller.scrollOffset.value > 10
            ? ""
            : (controller.chapterDetail.value.chapterTitle ?? ""))),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
                image: DecorationImage(
              image: AssetImage(AppImagePath.community_bg_novel),
              fit: BoxFit.fill,
            )),
            width: 1.sw,
            height: 1.sh,
          ),
          SingleChildScrollView(
            controller: controller.scrollController,
            padding: EdgeInsets.only(top: 80.h),
            child: Column(
              children: [
                // SizedBox(
                //   height: 60.h,
                // ),
                // Container(
                //   padding: EdgeInsets.symmetric(horizontal: 14.w),
                //   child: Obx(() {
                //     return Text(
                //       state.chapterInfo.value.chapterTitle ?? "",
                //       style:
                //           TextStyle(fontSize: 20.w, color: ColorX.color_333333),
                //     );
                //   }),
                // ),
                Container(
                  padding: EdgeInsets.all(14.r),
                  child: Obx(() => controller.textContent.value.isEmpty
                      ? Container()
                      : Text(
                          controller.textContent.value,
                          style: TextStyle(
                              fontSize: 16.w, color: const Color(0xff333333)),
                        )),
                )
              ],
            ),
          ),
          Obx(() => controller.isShowJumpButtons
              ? Positioned(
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
                  ))
              : Container()),
        ],
      ),
    );
  }
}
