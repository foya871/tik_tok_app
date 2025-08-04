/*
 * @Author: wangdazhuang
 * @Date: 2025-02-17 15:01:29
 * @LastEditTime: 2025-02-20 15:42:48
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/components/no_more/no_data_candom.dart
 */
import 'package:flutter/widgets.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/utils/color.dart';

class NoDataCandom extends StatelessWidget {
  const NoDataCandom({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Image.asset(AppImagePath.shi_pin_no_data, width: 100.w),
        14.verticalSpaceFromWidth,
        Text(
          '空空如也～～～',
          style: TextStyle(
            color: COLOR.color_999999,
            fontSize: 14.w,
          ),
        ),
      ],
    );
  }
}
