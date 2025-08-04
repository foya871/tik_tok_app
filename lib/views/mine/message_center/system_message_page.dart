import 'package:tik_tok_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';

import 'system_message_page_controller.dart';

class SystemMessagePage extends GetView<SystemMessagePageController> {
  const SystemMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      appBar: AppBar(
        backgroundColor: COLOR.transparent,
        shadowColor: COLOR.transparent,
        title: const Text('系统消息'),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Get.toNamed(Routes.messageCenterDetailPage,
                arguments: {"title": 1});
          },
          child: Container(
            height: 48.w,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                ImageView(
                  src: AppImagePath.mine_mine_message_icon,
                  width: 48.w,
                  height: 48.w,
                ),
                SizedBox(width: 12.w),
                Text(
                  "评价通知",
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600),
                )
              ],
            ),
          ),
        ),
        SizedBox(
          height: 12.w,
        ),
        InkWell(
          onTap: () {
            Get.toNamed(Routes.messageCenterDetailPage,
                arguments: {"title": 2});
          },
          child: Container(
            height: 48.w,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                ImageView(
                  src: AppImagePath.mine_mine_message_icon2,
                  width: 48.w,
                  height: 48.w,
                ),
                SizedBox(width: 12.w),
                Text(
                  "消息通知",
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
