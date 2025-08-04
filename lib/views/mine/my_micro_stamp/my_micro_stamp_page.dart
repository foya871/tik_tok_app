/*
 * @Author: wangdazhuang
 * @Date: 2025-03-03 13:53:46
 * @LastEditTime: 2025-03-04 17:18:38
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /xhs_app/lib/views/mine/mine_group/my_micro_stamp_page.dart
 */
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/image_view.dart';
import '../mine_page_controller.dart';
import 'my_micro_stamp_page_controller.dart';

class MyMicroStampPage extends GetView<MyMicroStampPageController> {
  const MyMicroStampPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: const AppBarView(titleText: "我的徽章"),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        controller: ScrollController(),
        child: _buildUserProfile(),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 12.w,
        ),
        //  头像和昵称信息
        buildUserAvatarInfo(Get.find<MinePageController>()).marginBottom(18.w),
        ImageView(
          src: AppImagePath.mine_ming_member_level_bg,
          width: 0.97.sw,
        ),
        SizedBox(
          height: 12.w,
        ),
        ImageView(
          src: AppImagePath.mine_ming_member_level_icon1,
          width: 100.w,
        ),
        Obx(() => controller.stampDataBeans.isNotEmpty
            ? GridView.builder(
                padding: EdgeInsets.only(top: 16.w),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.stampDataBeans.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 7.w,
                  crossAxisSpacing: 7.w,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) => _buildItemView(
                    controller.stampDataBeans[index], 162.w, 144.w),
              )
            : const SizedBox.shrink())
      ],
    );
  }

  //  头像和昵称信息
  Widget buildUserAvatarInfo(MinePageController controller) {
    return Row(
      children: [
        SizedBox(width: 14.w),
        ClipRRect(
            borderRadius: BorderRadius.circular(50.w),
            child: Container(
              color: Colors.white,
              width: 40.w,
              height: 40.w,
              child: Obx(
                () => Center(
                  child: ImageView(
                    src: "${controller.userService.user.logo}",
                    width: 96.w,
                    height: 96.w,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(48.w),
                    defaultPlace: AppImagePath.app_default_placeholder_v,
                  ).onTap(() {
                    if (controller.userService.user.account == null ||
                        controller.userService.user.account!.isEmpty) {
                      controller.onClick("登录");
                    } else {
                      controller.onClick("编辑资料");
                    }
                  }),
                ),
              ),
            )),
        SizedBox(
          width: 10.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => TextView(
                text: controller.userService.user.nickName ?? '游客0000',
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: COLOR.white,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildItemView(StampDataBean stampDataBean, double w, double w2) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.w)),
          border: Border.all(color: Colors.white.withAlpha(0x30))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            src: stampDataBean.path ?? "",
            width: 93.w,
            height: 108.w,
          ),
          Text(
            "资深玩家",
            style: TextStyle(fontSize: 14.sp, color: Colors.white),
          ),
          Text(
            "登录超过365天",
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          )
        ],
      ),
    );
  }
}
