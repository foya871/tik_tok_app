import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generate/app_image_path.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/ad_jump.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/init_ad_vertisement_info.dart';

class ShortVPBottomAd extends StatefulWidget {
  const ShortVPBottomAd({super.key});

  @override
  _ShortVPBottomAdState createState() => _ShortVPBottomAdState();
}

class _ShortVPBottomAdState extends State<ShortVPBottomAd> {
  AdvertisementInfos? _ad;
  @override
  void initState() {
    _ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_BOTTOM);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_ad == null) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      height: 34.w,
      margin: EdgeInsets.symmetric(vertical: 8.w, horizontal: 14.w),
      padding: EdgeInsets.only(left: 10.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(AppImagePath.short_bottom_ad_bg),
            fit: BoxFit.fitWidth),
      ),
      alignment: Alignment.centerLeft,
      child: Text(
        _ad!.adName ?? '',
        style: TextStyle(color: COLOR.color_00ACE1, fontSize: 13.w),
      ),
    ).onOpaqueTap(() => kAdInfoJump(_ad!));
  }
}
