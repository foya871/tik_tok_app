import 'dart:math';

import 'package:tik_tok_app/components/ad_cells/ad_base_cell.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PausedAd extends StatelessWidget {
  const PausedAd({super.key});

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    if (ads.isEmpty) return const SizedBox.shrink();
    final randomAd = ads[Random().nextInt(ads.length)];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
      child: AdBaseCell.banner(randomAd),
      // child: ClipRRect(
      //   borderRadius: BorderRadius.circular(10.w),
      //   child: AdBaseCell.smallBanner(randomAd),
      // ),
    );
  }
}
