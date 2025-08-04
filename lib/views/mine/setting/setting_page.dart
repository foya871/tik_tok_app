/*
 * @Author: guotengda 13633825326@163.com
 * @Date: 2025-03-18 18:51:05
 * @LastEditors: guotengda 13633825326@163.com
 * @LastEditTime: 2025-03-18 22:40:41
 * @FilePath: /tik_tok_app/lib/views/mine/setting/setting_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/setting/setting_controller.dart';

import '../../../components/app_bg_view.dart';
import '../../../routes/routes.dart';

class SettingPage extends GetView<SettingController> {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      resizeToAvoidBottomInset: false,
      appBar: const AppBarView(
        titleText: "设置",
        isShowBottomLine: true,
      ),
      body: _buildMainBody(),
    );
  }

  _buildMainBody() {
    return Column(children: [
      SizedBox(
        height: 150.w,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.w),
            Obx(() {
              return ImageView(
                  src: controller.avatarPath.value,
                  width: 90.w,
                  height: 90.w,
                  borderRadius: BorderRadius.circular(45.w));
            }).onOpaqueTap(() => controller.onClick('更换头像')),
            SizedBox(height: 8.w),
            TextView(
              text: '点击更换头像',
              fontSize: 14.w,
              color: COLOR.white.withValues(alpha: 0.8),
            ),
          ],
        ),
      ).onOpaqueTap(() => controller.nickNameFocusNode.unfocus()),
      _buildeNickName(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildUserId(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildAutoPlay(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildMyCity(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildAcc(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildCleanCache(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      _buildCheckUpdate(),
      Divider(color: COLOR.white_10, height: 1.w).marginBottom(19.w),
      const Spacer(),
      AppBgView(
          height: 40.w,
          backgroundColor: COLOR.color_ff004e,
          radius: 4.w,
          onTap: controller.saveUserInfo,
          child: TextView(
            text: '保存',
            color: COLOR.white,
            fontSize: 15.w,
          )).marginBottom(MediaQuery.of(Get.context!).padding.bottom),
    ]).paddingHorizontal(14.w);
  }

  Widget _buildeNickName() {
    return SizedBox(
      height: 35.w,
      child: Row(
        children: [
          TextView(
            text: '用户昵称',
            fontSize: 16.w,
            color: COLOR.white_80,
          ),
          30.w.horizontalSpace,
          Expanded(
            child: TextField(
              focusNode: controller.nickNameFocusNode,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '用户名最多8个字',
                hintStyle: TextStyle(
                  color: COLOR.white_60,
                  fontSize: 14.w,
                ),
                contentPadding: EdgeInsets.only(left: 0.w),
                counterText: '',
              ),
              style: TextStyle(
                color: COLOR.white,
                fontSize: 14.w,
              ),
              cursorColor: COLOR.white,
              maxLength: 8,
              textAlign: TextAlign.right,
              controller: controller.usernameController,
              inputFormatters: [
                LengthLimitingTextInputFormatter(8),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildUserId() {
    return SizedBox(
      height: 35.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: '用户ID',
            fontSize: 16.w,
            color: COLOR.white_80,
          ),
          TextView(
            text: controller.userService.user.userId.toString(),
            fontSize: 14.w,
            color: COLOR.white,
          ),
        ],
      ),
    );
  }

  Widget _buildAutoPlay() {
    return SizedBox(
      height: 35.w,
      child: Obx(() {
        return Row(
          children: [
            TextView(
              text: '自动播放',
              fontSize: 16.w,
              color: COLOR.white_80,
            ),
            const Spacer(),
            ImageView(
              src: controller.autoPlay.value
                  ? AppImagePath.mine_user_switch_on
                  : AppImagePath.mine_user_switch_off,
              width: 48.w,
              height: 24.w,
            ).onOpaqueTap(() => controller.onClick('switch')),
          ],
        );
      }),
    );
  }

  Widget _buildMyCity() {
    return SizedBox(
      height: 35.w,
      child: Obx(() {
        return Row(
          children: [
            TextView(
              text: '我的城市',
              fontSize: 16.w,
              color: COLOR.white_80,
            ),
            const Spacer(),
            TextView(
                    text: controller.cityName.value,
                    fontSize: 14.w,
                    color: controller.cityName.value == '未选择'
                        ? COLOR.white_60
                        : COLOR.white)
                .marginRight(5.w),
            Icon(
              Icons.arrow_forward_ios,
              size: 12.w,
              color: COLOR.color_acacb8,
            ),
          ],
        );
      }),
    ).onOpaqueTap(() => controller.onClick('选择城市'));
  }

  Widget _buildAcc() {
    return SizedBox(
      height: 35.w,
      child: Obx(() {
        return Row(
          children: [
            TextView(
              text: '账号密码',
              fontSize: 16.w,
              color: COLOR.white_80,
            ),
            const Spacer(),
            TextView(
                    text: controller.userService.user.account ?? '',
                    fontSize: 14.w,
                    color: COLOR.white_60)
                .marginRight(5.w),
            Icon(
              Icons.arrow_forward_ios,
              size: 12.w,
              color: COLOR.color_acacb8,
            ),
          ],
        );
      }),
    ).onOpaqueTap(() => Get.toNamed(Routes.login));
  }

  Widget _buildCleanCache() {
    return SizedBox(
      height: 35.w,
      child: Obx(() {
        return Row(
          children: [
            TextView(
              text: '清除缓存',
              fontSize: 16.w,
              color: COLOR.white_80,
            ),
            Spacer(),
            TextView(
                    text: controller.imageCachesize.value,
                    fontSize: 14.w,
                    color: COLOR.white_60)
                .marginRight(5.w),
            Icon(
              Icons.arrow_forward_ios,
              size: 12.w,
              color: COLOR.color_acacb8,
            ),
          ],
        );
      }),
    ).onOpaqueTap(() {
      controller.clearCache();
    });
  }

  Widget _buildCheckUpdate() {
    return SizedBox(
      height: 35.w,
      child: Obx(() {
        return Row(
          children: [
            TextView(
              text: '检查更新',
              fontSize: 16.w,
              color: COLOR.white_80,
            ),
            const Spacer(),
            if (controller.version.value != '已是最新版本')
              Container(
                width: 6.w,
                height: 6.w,
                decoration: BoxDecoration(
                  color: COLOR.color_f50d4b,
                  borderRadius: BorderRadius.circular(3.w),
                ),
              ).marginRight(4.w),
            TextView(
                    text: controller.version.value,
                    fontSize: 14.w,
                    color: COLOR.white_60)
                .marginRight(5.w),
            Icon(
              Icons.arrow_forward_ios,
              size: 12.w,
              color: COLOR.color_acacb8,
            ),
          ],
        );
      }),
    ).onOpaqueTap(() => controller.onClick('检查更新'));
  }

  Widget _buildItem(String title, String value) {
    return SizedBox(
      height: 35.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: title,
            fontSize: 14.w,
            color: Colors.white,
          ),
          const Spacer(),
          TextView(
            text: value,
            fontSize: 14.w,
            color: COLOR.color_999999,
          ),
          5.w.horizontalSpace,
          Icon(
            Icons.arrow_forward_ios,
            size: 12.w,
            color: COLOR.color_acacb8,
          ),
        ],
      ),
    );
  }
}
