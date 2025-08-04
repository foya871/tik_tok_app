import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/enum.dart';

class RestrictedZoneMask extends StatelessWidget {
  const RestrictedZoneMask({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: Image.asset(
            AppImagePath.restricted_zone_bg,
            // width: double.infinity,
            // height: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          top: 160.h,
          width: 315.7.w,
          child: Image.asset(AppImagePath.restricted_zone_header),
        ),
        Positioned(
          top: 160.h + 20.h + 100.h,
          width: 312.w,
          child: Image.asset(AppImagePath.restricted_zone_texts),
        ),
        Positioned(
          top: 160.h + 20.h + 100.h + 100.h,
          width: 218.w,
          child: GestureDetector(
            onTap: () {
              Get.toVip(
                fromPosition: Jump2VipPageReportFromPositionTypeEnum.forbidden,
              );
              // Get.toWalletCenter();
            },
            child: Image.asset(AppImagePath.restricted_zone_btn),
          ),
        ),
        Positioned(
          top: 160.h + 20.h + 100.h + 100.h + 100.h,
          width: 220.w,
          child: Image.asset(AppImagePath.restricted_zone_tip),
        ),
      ],
    );
  }
}
