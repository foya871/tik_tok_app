import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/utils.dart';

class WatchNumWidget extends StatelessWidget {
  const WatchNumWidget({super.key, required this.watchNum});

  final int watchNum;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4.w,
      children: [
        Image.asset(
          AppImagePath.player_ic_watch_num,
          width: 20.w,
        ),
        Text(
          Utils.numFmt(watchNum),
          style: TextStyle(fontSize: 12.sp),
        )
      ],
    );
  }
}
