import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/ad_banner/circle_ad.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/init_ad_vertisement_info.dart';

class ShortVPSpinAd extends StatefulWidget {
  const ShortVPSpinAd({super.key});

  @override
  State<ShortVPSpinAd> createState() => _ShortVPSpinAdState();
}

class _ShortVPSpinAdState extends State<ShortVPSpinAd>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final AdvertisementInfos? _ad;

  @override
  void initState() {
    super.initState();
    _ad = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_ad == null) {
      return const SizedBox.shrink();
    }
    return Center(
      child: RotationTransition(
        turns: _controller,
        child: CircleAd(_ad, size: 50.w),
      ),
    );
  }
}
