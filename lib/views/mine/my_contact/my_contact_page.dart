import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'my_contact_page_controller.dart';

class MyContactPage extends GetView<MyContactPageController> {
  const MyContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的联系方式')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        TextView(
          text: "联系方式",
          fontSize: 15.w,
          color: COLOR.white,
        ),
        5.verticalSpace,
        AppBgView(
          height: 45.w,
          backgroundColor: COLOR.color_212326,
          radius: 5.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: TextField(
            controller: controller.phoneController,
            style: TextStyle(color: COLOR.white, fontSize: 13.w),
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: '请输入手机号码',
              hintStyle: TextStyle(color: COLOR.color_7B808E, fontSize: 13.w),
              border: InputBorder.none,
            ),
          ),
        ),
        15.verticalSpace,
        Obx(() => AppBgView(
              height: 40.w,
              radius: 20.w,
              backgroundColor: COLOR.color_ff3c4d,
              text: controller.userService.isVIP ? "保存" : "30金币 修改联系方式",
              textColor: COLOR.white,
              textSize: 15.w,
              onTap: () {
                if (!controller.userService.isVIP) {
                  controller.saveContact();
                } else {
                  showAlertDialog(
                    Get.context!,
                    title: "温馨提示",
                    message: "您暂时非永久卡及以上的会员请升级会员再来填写联系方式",
                    rightText: "立即升级",
                    onRightButton: () => Get.toVip(),
                  );
                }
              },
            )),
        15.verticalSpace,
        TextView(
          text: "温馨提示：\n为避免虚假信息给我们的用户造成不必要的财产损失，仅针对永久卡及以上的会员开放给您造成不便，请多谅解。",
          fontSize: 12.w,
          color: COLOR.color_9B9B9B,
        ),
      ],
    ).paddingHorizontal(15.w);
  }
}
