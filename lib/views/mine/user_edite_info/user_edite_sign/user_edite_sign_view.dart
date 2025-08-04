import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/app_bar/app_bar_view.dart';
import '../../../../components/text_view.dart';
import '../../../../utils/color.dart';
import 'user_edite_sign_controller.dart';

class UserEditeSignPage extends StatelessWidget {
  UserEditeSignPage({Key? key}) : super(key: key);

  final UserEditeSignController controller = Get.put(UserEditeSignController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: '修改简介',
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
      body: _buildBody(),
    );
  }

  _buildBody() {
    return Container(
      width: 360.w,
      height: 310.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 270.w,
            child: TextField(
              controller: controller.signController,
              maxLength: 200,
              maxLines: 5,
              style: TextStyle(color: COLOR.white, fontSize: 15.w),
              decoration: InputDecoration(
                hintText: '点击添加介绍，让大家认识你…',
                counterText: '',
                hintStyle: TextStyle(
                  fontSize: 15.w,
                  color: COLOR.color_999999,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          8.verticalSpace,
          Container(
            height: 1.w,
            width: 360.w - 28.w,
            color: COLOR.color_222222,
          ),
          10.verticalSpace,
          Obx(() {
            return TextView(
              text: '简介最多200字，${controller.charCount.value}/200',
              fontSize: 13.w,
              color: COLOR.color_999999,
            );
          }),
        ],
      ),
    );
  }
}
