import 'dart:math';

import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'style.dart';

const colors = [
  Color(0xffff9c9c),
  Color(0xff54AEFF),
  Color(0xff05CD09),
];

class AdBaseCell extends StatelessWidget {
  final AdListCellStyle style;

  final AdvertisementInfos ad;

  const AdBaseCell({
    super.key,
    required this.style,
    required this.ad,
  });

  factory AdBaseCell.banner(
    AdvertisementInfos ad,
  ) {
    return AdBaseCell(
      style: AdListCellStyle.banner,
      ad: ad,
    );
  }

  factory AdBaseCell.smallBanner(
    AdvertisementInfos ad,
  ) {
    return AdBaseCell(
      style: AdListCellStyle.smallBanner,
      ad: ad,
    );
  }

  factory AdBaseCell.appSquare(
    AdvertisementInfos ad,
  ) {
    return AdBaseCell(
      style: AdListCellStyle.square,
      ad: ad,
    );
  }

  factory AdBaseCell.appCircle(
    AdvertisementInfos ad,
  ) {
    return AdBaseCell(
      style: AdListCellStyle.circle,
      ad: ad,
    );
  }

  factory AdBaseCell.text(
    AdvertisementInfos ad,
  ) {
    return AdBaseCell(
      style: AdListCellStyle.text,
      ad: ad,
    );
  }

  void _jump() => kAdjump(ad, ad.adId);

  Widget _buildBanner({bool isSmallBanner = false}) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: GestureDetector(
        onTap: () {
          _jump();
        },
        child: Stack(
          children: [
            ImageView(
              width: double.infinity,
              height: double.infinity,
              src: ad.adImage ?? '',
              fit: BoxFit.fill,
            ),
            Positioned(
              top: 2.w,
              right: 2.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.54),
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: Text(
                  '广告',
                  style: TextStyle(color: Colors.white, fontSize: 10.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallBanner() {
    return AspectRatio(
      aspectRatio: 16 / 4.5,
      child: _buildBanner(isSmallBanner: true),
    );
  }

  Widget _buildSquare() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1 / 1, // 正方形图片
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(5.w)),
            child: ImageView(
              src: ad.adImage ?? '',
            ),
          ),
        ),
        SizedBox(
          height: 12.w,
        ),
        Text(
          ad.adName ?? '',
          style: TextStyle(
            fontSize: 15.sp,
            color: Colors.white,
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }

  Widget _buildCircle() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1 / 1, // 正方形图片
          child: ClipOval(
            child: ImageView(
              src: ad.adImage ?? '',
            ),
          ),
        ),
        SizedBox(
          height: 6.w,
        ),
        Text(
          ad.adName ?? '',
          style: TextStyle(
            fontSize: 15.sp,
            color: Colors.white,
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }

  Widget _buildText() {
    final color = colors[Random().nextInt(colors.length)];
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      decoration: BoxDecoration(
        // color: color,
        borderRadius: BorderRadius.all(Radius.circular(5.w)),
        border: Border.all(color: color),
      ),
      child: Text(
        ad.adName ?? '',
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      AdListCellStyle.banner => _buildBanner().onTap(_jump),
      AdListCellStyle.square => _buildSquare().onTap(_jump),
      AdListCellStyle.circle => _buildCircle().onTap(_jump),
      AdListCellStyle.text => _buildText().onTap(_jump),
      AdListCellStyle.smallBanner => _buildSmallBanner(),
      _ => const SizedBox.shrink(),
    };
  }
}
