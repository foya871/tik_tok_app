import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/color.dart';
import 'user_edite_info_controller.dart';

class UserEditeInfoPage extends StatelessWidget {
  UserEditeInfoPage({super.key});

  final UserEditeInfoController controller = Get.put(UserEditeInfoController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
            child: Container(
          color: COLOR.color_161616,
        )),
        Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Obx(() {
              return ImageView(
                src: controller.bgPath.value,
                width: 360.w,
                height: 253.w,
                defaultPlace: AppImagePath.mine_top_bg,
              );
            })),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: _buildAppBar(),
          body: _buildBody(),
        )
      ],
    );
  }

  _buildBody() {
    return SizedBox(
      width: 360.w,
      height: 556.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          70.verticalSpace,
          _buildAvator(),
          40.verticalSpace,
          _buildEditeView()
        ],
      ),
    );
  }

  Widget _buildEditeView() {
    int leavUP = controller.userService.user.upLevel!;
    return Container(
      width: 360.w,
      height: 200.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                  width: 70.w,
                  height: 21,
                  child: TextView(
                      text: '名字', fontSize: 15.w, color: COLOR.color_999999)),
              SizedBox(
                  width: 247.w,
                  child: Obx(() {
                    return TextView(
                      text: controller.userService.user.nickName!.isNotEmpty
                          ? controller.userService.user.nickName!
                          : '游客0000',
                      color: COLOR.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    );
                  })).onTap(() => controller.onClick('名字')),
              ImageView(
                      src: AppImagePath.mine_user_edite_arrow,
                      width: 5.w,
                      height: 9.w)
                  .marginLeft(10.w)
            ],
          ),
          30.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                  width: 70.w,
                  height: 21,
                  child: TextView(
                      text: '简介', fontSize: 15.w, color: COLOR.color_999999)),
              SizedBox(
                  width: 247.w,
                  child: Obx(() {
                    return TextView(
                      text: controller.userService.user.personSign!.isNotEmpty
                          ? controller.userService.user.personSign!
                          : '点击添加介绍，让大家认识你…',
                      color: controller.userService.user.personSign!.isNotEmpty
                          ? Colors.white
                          : COLOR.color_999999,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontSize: 15,
                    );
                  })).onTap(() => controller.onClick('个人简介')),
              ImageView(
                      src: AppImagePath.mine_user_edite_arrow,
                      width: 5.w,
                      height: 9.w)
                  .marginLeft(10.w)
            ],
          ),
          30.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                  width: 70.w,
                  height: 21,
                  child: TextView(
                      text: '城市', fontSize: 15.w, color: COLOR.color_999999)),
              SizedBox(
                  width: 247.w,
                  child: Obx(() {
                    return TextView(
                      text: controller.cityName.value.isNotEmpty
                          ? controller.cityName.value
                          : '选择城市',
                      color: controller.cityName.value.isNotEmpty
                          ? Colors.white
                          : COLOR.color_999999,
                      fontSize: 15,
                    );
                  })).onTap(() => controller.onClick('选择城市')),
              ImageView(
                      src: AppImagePath.mine_user_edite_arrow,
                      width: 5.w,
                      height: 9.w)
                  .marginLeft(10.w)
            ],
          ),
          30.verticalSpace,
          leavUP >= 5
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                        width: 70.w,
                        height: 21,
                        child: TextView(
                            text: '广告图',
                            fontSize: 15.w,
                            color: COLOR.color_999999)),
                    SizedBox(
                        width: 247.w,
                        child: const TextView(
                          text: '点击更换博主广告位',
                          color: COLOR.color_999999,
                          fontSize: 15,
                        )).onTap(() => controller.onClick('广告图')),
                    ImageView(
                            src: AppImagePath.mine_user_edite_arrow,
                            width: 5.w,
                            height: 9.w)
                        .marginLeft(10.w)
                  ],
                )
              : const SizedBox.shrink()
        ],
      ),
    );
  }

  Widget _buildAvator() {
    return Column(
      children: [
        Container(
          width: 104.w,
          height: 104.w,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(52.w),
          ),
          child: Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Obx(() {
                return ImageView(
                  src: controller.avatarPath.value,
                  width: 100.w,
                  height: 100.w,
                  borderRadius: BorderRadius.circular(50.w),
                );
              }),
              Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.w),
                    color: Colors.black.withValues(alpha: 0.5)),
              ),
              ImageView(
                src: AppImagePath.mine_user_edite_camere,
                width: 30.w,
                height: 30.w,
              ),
            ],
          ),
        ).onTap(() => controller.onClick('更换头像')),
        9.verticalSpace,
        TextView(
          text: '点击更换头像',
          fontSize: 15.w,
          color: COLOR.color_FACC00,
        )
      ],
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      actions: [
        ImageView(
                src: AppImagePath.mine_user_change_top_bg,
                width: 105.w,
                height: 32.w)
            .onTap(() => controller.onClick('更换背景'))
            .marginRight(14.w)
      ],
      elevation: 0,
    );
  }
}
