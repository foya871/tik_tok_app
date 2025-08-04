import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/image_view.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/color.dart';

class ShortCountDownAd extends StatefulWidget {
  final AdvertisementInfos? ad;
  const ShortCountDownAd(this.ad, {super.key});

  @override
  State createState() => _State();
}

class _State extends SafeState<ShortCountDownAd> {
  static const maxSeconds = 12;
  late int _remainingSeconds;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = maxSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _remainingSeconds--;
        if (_remainingSeconds <= 0) {
          _timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = widget.ad;
    if (ad == null || _remainingSeconds <= 0) {
      return const SizedBox.shrink();
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ImageView(
          src: ad.adImage ?? '',
          width: 150.w,
          height: 30.w,
          fit: BoxFit.cover,
          borderRadius: Styles.borderRadius.all(4.w),
        ),
        Positioned(
          top: -10.w,
          right: -10.w,
          child: Container(
            decoration: BoxDecoration(
              color: COLOR.black.withValues(alpha: 0.7),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$_remainingSeconds',
              style: TextStyle(color: COLOR.white, fontSize: 12.w),
            ),
          ),
        ),
      ],
    );
  }
}
