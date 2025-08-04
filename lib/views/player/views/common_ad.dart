/*
 * @Author: wangdazhuang
 * @Date: 2025-02-20 19:13:43
 * @LastEditTime: 2025-02-24 18:49:41
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/views/player/views/common_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

class CommonAd extends StatefulWidget {
  const CommonAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<CommonAd> {
  AdvertisementInfos? ad;

  @override
  void initState() {
    final list = initSequenceAdvertisementInfo(AdPlaceNameEnum.PLAY_WIDGET);
    if (list.isNotEmpty) {
      ad = list.first;
      if (mounted) {
        setState(() {});
      }
    }
    super.initState();
  }

  void tapAd() {
    if (ad == null) return;
    jumpExternalAddress(ad!.adJump ?? '', null);
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
      clipBehavior: Clip.hardEdge,
      height: 100.w,
      child: ImageView(
        src: ad!.adImage ?? '',
        height: 100.w,
      ),
    ).onTap(tapAd);
  }
}
