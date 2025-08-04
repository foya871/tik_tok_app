import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/init_ad_vertisement_info.dart';
import '../short_v_p_pause_widget.dart';

class ShortVPPauseAd extends StatefulWidget {
  final VoidCallback play;
  const ShortVPPauseAd({super.key, required this.play});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPPauseAd> {
  AdvertisementInfos? ad;
  bool _adClosed = false;

  @override
  void initState() {
    ad = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null || _adClosed) return const ShortVPPauseWidget();
    return Align(
      alignment: const Alignment(0, -0.1),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RectAd(
            ad!,
            width: 160.w,
            height: 98.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.zero,
          ),
          10.verticalSpaceFromWidth,
          Image.asset(
            AppImagePath.short_close_ad_black,
            width: 18.w,
            height: 18.w,
          ).onTap(() {
            widget.play();
            _adClosed = true;
            setState(() {});
          }),
        ],
      ),
    );
  }
}
