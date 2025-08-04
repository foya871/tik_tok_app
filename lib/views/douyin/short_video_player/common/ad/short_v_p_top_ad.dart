import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/image_view.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/init_ad_vertisement_info.dart';

class ShortVPTopAd extends StatefulWidget {
  final List<AdvertisementInfos> ads;
  const ShortVPTopAd(this.ads, {super.key});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPTopAd> {
  static bool _closed = false; // 全局
  AdvertisementInfos? ad;
  @override
  void initState() {
    ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_TOP);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 18.w,
        height: 18.w,
      ).onTap(() {
        setState(() {
          _closed = true;
        });
      });

  Widget _buildAd() => Row(
        children: [
          ImageView(
            src: ad?.adImage ?? '',
            width: 40.w,
            height: 40.w,
            borderRadius: Styles.borderRadius.all(8.w),
          ),
          5.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ad?.adName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 13.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (ad?.desc?.isNotEmpty == true)
                  Text(
                    ad?.desc ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 12.w,
                    ),
                  ),
              ],
            ),
          )
        ],
      ).onTap(() => kAdjump(ad, ad?.adId ?? 0));

  @override
  Widget build(BuildContext context) {
    if (ad == null || _closed) {
      return const SizedBox();
    }
    return Container(
      decoration: BoxDecoration(
        color: COLOR.black.withValues(alpha: 0.7),
        borderRadius: Styles.borderRadius.all(4.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: _buildAd()),
          10.horizontalSpace,
          _buildClose(),
        ],
      ),
    ).baseMarginHorizontal;
  }
}
