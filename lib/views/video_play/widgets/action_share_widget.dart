import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';

class ActionShareWidget extends StatelessWidget {
  const ActionShareWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toShare();
      },
      child: Row(
        spacing: 4.w,
        children: [
          Image.asset(AppImagePath.player_ic_share, width: 20.w),
          Text(
            "分享",
            style: TextStyle(fontSize: 12.w, color: Colors.white),
          )
        ],
      ),
    );
  }
}
