import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/portray_play/portray_detail_page_controller.dart';

import '../../components/app_bar/app_bar_view.dart';
import '../../components/image_view.dart';
import '../../components/picture_cell/not_vip_tips_dialog.dart';
import '../../generate/app_image_path.dart';
import '../../services/user_service.dart';

class PortrayDetailPage extends StatelessWidget {
  const PortrayDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PortrayDetailPageController>(
        init: PortrayDetailPageController(),
        builder: (controller) {
          final imgList = controller.detail.imgList;
          return Scaffold(
            appBar: AppBarView(
              titleText:
                  '${controller.currentPage.value + 1}/${imgList?.length ?? 1}',
            ),
            body: Stack(
              children: [
                SizedBox(
                  width: Get.width,
                  height: Get.height -
                      kToolbarHeight -
                      MediaQuery.of(Get.context!).padding.top,
                ),
                Positioned.fill(
                    child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: imgList?.length,
                  onPageChanged: (int page) {
                    controller.currentPage.value = page;
                    controller.update();
                  },
                  itemBuilder: (context, index) {
                    return ImageView(
                      src: imgList?[index] ?? '',
                      fit: BoxFit.contain,
                    );
                  },
                )),
                Positioned(
                  bottom: 0.w,
                  left: 0.w,
                  right: 0,
                  child: Container(
                    width: Get.width,
                    height: 150,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImagePath.icons_ic_gradient),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "${controller.detail.title ?? 0}",
                          style: const TextStyle(color: Colors.white),
                        ),
                        16.h.verticalSpace,
                        Row(
                          children: [
                            Expanded(
                                child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                          (controller.detail.favorite ?? false)
                                              ? AppImagePath.community_praise
                                              : AppImagePath
                                                  .community_praise_no,
                                          width: 20,
                                          height: 20)
                                      .marginRight(3.w),
                                  Text(
                                    '${controller.detail.favoritesNum ?? 0}',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 12.sp),
                                  )
                                ],
                              ),
                            ).onOpaqueTap(() => controller.favoritePicInfo(
                                    !(controller.detail.favorite ?? false)))),
                            Visibility(
                                visible: !kIsWeb,
                                child: Expanded(
                                    child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        AppImagePath.mine_cell_download,
                                        width: 20,
                                        height: 20,
                                      ).marginRight(3.w),
                                      Text(
                                        '下载',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp),
                                      )
                                    ],
                                  ),
                                ).onOpaqueTap(() {
                                  // picType=1时 非VIP不允许查看详情
                                  if (controller.detail.picType == 1 &&
                                      Get.find<UserService>().isVIP == false) {
                                    NotVipTipsDialog().show();
                                    return;
                                  }
                                  controller.downloadPic(controller.detail
                                      .imgList![controller.currentPage.value]);
                                }))),
                            Expanded(
                                child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    AppImagePath.short_share,
                                    width: 20,
                                    height: 20,
                                  ).marginRight(3.w),
                                  Text(
                                    '${controller.detail.fakeFavoritesNum ?? 0}',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 12.sp),
                                  )
                                ],
                              ),
                            ).onOpaqueTap(() => Get.toShare()))
                          ],
                        ).marginBottom(20.w)
                      ],
                    ).paddingSymmetric(horizontal: 14.w).marginBottom(12.w),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
