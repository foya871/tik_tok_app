/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 14:36:38
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-02-20 15:42:12
 * @FilePath: /tik_tok_app/lib/components/no_more/no_data.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoData extends StatelessWidget {
  final String tips;

  const NoData({super.key, this.tips = '空空如也～～～'});

  const NoData.empty({super.key}) : tips = '空空如也～～～';

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImagePath.shi_pin_no_data,
              width: 100.w, height: 100.w),
          Text(
            tips,
            style: TextStyle(
                color: COLOR.hexColor('#ffffff').withValues(alpha: 0.6),
                fontSize: 14.w,
                fontWeight: FontWeight.w500),
          ).paddingTop(14.w)
        ],
      ),
    );
  }
}
