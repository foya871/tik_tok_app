import 'package:tik_tok_app/components/image_upload/image_upload.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/app_bar/app_bar_view.dart';
import '../../../../components/text_view.dart';
import '../../../../utils/color.dart';
import 'user_change_ad_controller.dart';

class UserChangeAdPage extends StatelessWidget {
  UserChangeAdPage({super.key});

  final UserChangeAdController controller = Get.put(UserChangeAdController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: '替换广告',
        actions: [
          TextView(
                  text: '保存',
                  color: COLOR.color_ff004e,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500)
              .onTap(() => controller.saveData())
              .marginRight(14.w)
        ],
      ),
      body: _buildNameBody(),
    );
  }

  Widget _buildNameBody() {
    return Container(
      width: 360.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          ImageUpload(
            success: (src) {
              if (src is List && src.isNotEmpty) {
                controller.imgPath.value = src[0];
              } else {
                controller.imgPath.value = '';
              }
            },
            limit: 1,
            width: 332.w,
            height: 60.w,
            isVertical: false,
            defaultImage: AppImagePath.mine_user_edite_ad_bgimg,
          ),
          12.verticalSpace,
          TextView(
              text: '广告位尺寸664*120', color: COLOR.color_999999, fontSize: 13.w),
          20.verticalSpace,
          TextView(
            text: '推广链接地址',
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
          10.verticalSpace,
          Container(
            width: 332.w,
            height: 64.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6.w),
              color: COLOR.color_1F1F1F,
            ),
            padding: EdgeInsets.all(12.w),
            child: TextField(
              controller: controller.adController,
              maxLines: null,
              maxLength: 500,
              style: TextStyle(color: COLOR.white, fontSize: 14.w),
              decoration: InputDecoration(
                hintText: '长按粘贴链接地址',
                counterText: '',
                hintStyle: TextStyle(
                  fontSize: 14.w,
                  color: COLOR.color_999999,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          )
        ],
      ),
    );
  }
}
