import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/save_screen/save_screen.dart';
import '../../../routes/routes.dart';
import '../../../utils/app_utils.dart';
import 'share_page_controller.dart';

class SharePage extends GetView<SharePageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: _buildAppBar(),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Padding(
      padding:
          EdgeInsets.only(left: 17.w, right: 17.w, top: 15.w, bottom: 30.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Screenshot(
                controller: controller.screenshotController,
                child: AppBgView(
                  width: 326.w,
                  height: 521.w,
                  imagePath: AppImagePath.mine_user_share_bg,
                  alignment: Alignment.bottomCenter,
                  padding:
                      EdgeInsets.only(left: 20.w, right: 20.w, bottom: 27.w),
                  child: Container(
                    height: 102.w,
                    width: 360.w - 84.w,
                    child: Row(
                      children: [
                        Container(
                          width: 102.w,
                          height: 102.w,
                          padding: EdgeInsets.all(4.w),
                          decoration: BoxDecoration(
                            color: COLOR.white,
                            borderRadius: BorderRadius.circular(6.w),
                            border:
                                Border.all(color: Colors.grey, width: 1.5.w),
                          ),
                          child: Center(
                            child: QrImageView(
                              padding: EdgeInsets.all(1.w),
                              data: controller.shareUrl.value,
                              size: 94.w,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ).marginRight(10.w),
                        Expanded(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: "我的推广码：",
                              color: COLOR.color_333333,
                              fontSize: 18.w,
                            ),
                            // 3.verticalSpace,
                            TextView(
                              text: controller.inviteCode.value,
                              color: COLOR.color_333333,
                              fontSize: 24.w,
                              fontWeight: FontWeight.w500,
                            ),
                            // 8.verticalSpace,
                            Obx(() => TextView(
                                  text: controller.shareUrl.value,
                                  color: COLOR.color_333333,
                                  overflow: TextOverflow.ellipsis,
                                  // maxLines: 2,
                                  fontSize: 16.w,
                                )),
                          ],
                        )),
                      ],
                    ),
                  ),
                )),
            25.verticalSpace,
            _buildSaveAndShareView(),
            40.verticalSpace,
          ],
        ),
      ),
    );
  }

  ///保存和分享
  _buildSaveAndShareView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          AppImagePath.mine_user_share_save,
          height: 48.w,
          width: 150.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          SaveScreen.onCaptureClick(
              Get.context!, controller.screenshotController,
              isBack: false);
        }),
        Image.asset(
          AppImagePath.mine_user_share_copy,
          height: 44.w,
          width: 150.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          AppUtils.copyToClipboard(controller.shareUrl.value);
        }),
      ],
    );
  }

  _buildAppBar() {
    return AppBarView(
      titleText: "分享推广",
      actions: [
        TextButton(
            onPressed: () {
              Get.toNamed(Routes.invitationRecord);
            },
            child: Text(
              "我的推广",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.w,
              ),
            ))
      ],
    );
  }
}
