import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../utils/color.dart';
import 'user_change_name_controller.dart';

class UserChangeNamePage extends StatelessWidget {
  UserChangeNamePage({super.key});

  final UserChangeNameController controller =
      Get.put(UserChangeNameController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: '修改名字',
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
      height: 160.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          TextView(text: '我的名字', color: COLOR.color_999999, fontSize: 15.w),
          10.verticalSpace,
          TextField(
            controller: controller.nameController,
            maxLength: 8,
            // focusNode: controller.nameNode,
            style: TextStyle(
                fontSize: 15.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: "用户名最多8个字",
              hintStyle: TextStyle(
                fontSize: 15.w,
                color: COLOR.hexColor('#999999'),
                fontWeight: FontWeight.w400,
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: COLOR.hexColor('#222222'),
                ),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(
                  color: COLOR.color_222222,
                ),
              ),
              disabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(
                  color: COLOR.color_222222,
                ),
              ),
            ),
          ),
          10.verticalSpace,
          TextView(
              text: '名字30天内可修改1次，名字最多8个字',
              color: COLOR.color_999999,
              fontSize: 13.w),
        ],
      ),
    );
  }
}
