import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/expandable/easy_expandable_text.dart';
import '../../../../model/advertisements/ad_resp_model.dart';
import '../../../../model/play/video_detail_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../../../utils/init_ad_vertisement_info.dart';
import 'ad/short_count_down_ad.dart';
import 'short_v_p_barrage_status_cell.dart';

///
/// 左边文字区域， 标签，名称，购买信息
///
class ShortVPDescArea extends StatefulWidget {
  final VideoBaseModel model;
  final VoidCallback? onTapBuy;

  const ShortVPDescArea(this.model, {super.key, this.onTapBuy});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShortVPDescArea> {
  late final AdvertisementInfos? ad;

  VideoBaseModel get base => widget.model;

  @override
  void initState() {
    ///倒计时广告
    ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_MARK);
    super.initState();
  }

  Widget _buildTags() {
    final items = base.tagTitles;
    if (items.isEmpty) return const SizedBox.shrink();
    return Wrap(
      runSpacing: 4.w,
      spacing: 5.w,
      children: items
          .map(
            (e) => Text(
              '#$e',
              style: TextStyle(
                color: COLOR.color_FACC00,
                fontSize: 14.w,
              ),
            ).onTap(() => Get.toSearchResult(e)),
          )
          .toList(),
    );
  }

  Widget _buildAd() => ShortCountDownAd(ad);

  Widget _buildTitle() => EasyExpandableText(
        base.title,
        maxLines: 3,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (ad != null) _buildAd().marginBottom(10.w),
        _buildTitle(),
        3.verticalSpaceFromWidth,
        // _buildBuyInfo(),
        // 6.verticalSpaceFromWidth,
        _buildTags(),
        ShortVPBarrageStatusCell(base.videoId),
      ],
    );
  }
}
