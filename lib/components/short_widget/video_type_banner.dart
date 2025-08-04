import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generate/app_image_path.dart';
import '../../utils/enum.dart';

class VideoTypeBanner extends StatelessWidget {
  final VideoTypeEnum videoType;
  const VideoTypeBanner(this.videoType, {super.key});
  @override
  Widget build(BuildContext context) {
    String asset;
    if (videoType == VideoTypeValueEnum.Pay) {
      asset = AppImagePath.shi_pin_pay_badge;
    } else if (videoType == VideoTypeValueEnum.VIP) {
      asset = AppImagePath.shi_pin_vip_badge;
    } else {
      // return const SizedBox.shrink();
      asset = AppImagePath.shi_pin_free_badge;
    }

    return Image.asset(asset, width: 30.w, height: 18.w);
  }
}
