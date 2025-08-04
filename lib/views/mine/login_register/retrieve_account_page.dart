/*
 * @Author: guotengda 13633825326@163.com
 * @Date: 2025-03-18 18:51:05
 * @LastEditors: guotengda 13633825326@163.com
 * @LastEditTime: 2025-03-18 22:39:24
 * @FilePath: /tik_tok_app/lib/views/mine/setting/setting_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RetrieveAccountPage extends StatelessWidget {
  const RetrieveAccountPage({super.key});

  _buildBody() {
    return Column(
      children: [
        _buildItem("账号凭证找回", "").onOpaqueTap(() {
          Get.toNamed(Routes.login);
        }),
        _buildSeparated(),
        _buildItem("联系客服找回", ""),
        _buildSeparated(),
      ],
    ).paddingOnly(left: 15.w, right: 14.w);
  }

  _buildSeparated() {
    return const Divider(
      color: COLOR.color_222222,
    );
  }

  Widget _buildItem(String title, String value) {
    return SizedBox(
      height: 64.w,
      child: Row(
        children: [
          TextView(
            text: title,
            fontSize: 14,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBar(
        backgroundColor: COLOR.color_161616,
        title: const Text("找回账号"),
      ),
      body: _buildBody(),
    );
  }
}
