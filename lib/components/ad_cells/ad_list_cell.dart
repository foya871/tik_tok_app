import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'ad_base_cell.dart';

import 'style.dart';

class AdListCell extends StatefulWidget {
  final AdPlaceEnum adPlaceEnum;

  final AdListCellStyle style;

  const AdListCell({
    super.key,
    required this.adPlaceEnum,
    required this.style,
  });

  factory AdListCell.banner(
    AdPlaceEnum adPlaceEnum,
  ) {
    return AdListCell(
      adPlaceEnum: adPlaceEnum,
      style: AdListCellStyle.banner,
    );
  }

  factory AdListCell.smallBanner(
    AdPlaceEnum adPlaceEnum,
  ) {
    return AdListCell(
      adPlaceEnum: adPlaceEnum,
      style: AdListCellStyle.smallBanner,
    );
  }

  factory AdListCell.appSquare(
    AdPlaceEnum adPlaceEnum,
  ) {
    return AdListCell(
      adPlaceEnum: adPlaceEnum,
      style: AdListCellStyle.square,
    );
  }

  factory AdListCell.appCircle(
    AdPlaceEnum adPlaceEnum,
  ) {
    return AdListCell(
      adPlaceEnum: adPlaceEnum,
      style: AdListCellStyle.circle,
    );
  }

  factory AdListCell.text(
    AdPlaceEnum adPlaceEnum,
  ) {
    return AdListCell(
      adPlaceEnum: adPlaceEnum,
      style: AdListCellStyle.text,
    );
  }

  @override
  State<AdListCell> createState() => _AdListCellState();
}

class _AdListCellState extends State<AdListCell> {
  List<AdvertisementInfos> ads = [];

  @override
  void initState() {
    super.initState();
    ads = initSequenceAdvertisementInfo(widget.adPlaceEnum);
  }

  @override
  Widget build(BuildContext context) {
    return switch (widget.style) {
      AdListCellStyle.banner => _AdCellBanner(ads: ads),
      AdListCellStyle.smallBanner => _AdCellSmallBanner(ads: ads),
      AdListCellStyle.square => _AdCellSquares(ads: ads),
      AdListCellStyle.circle => _AdCellCircles(ads: ads),
      AdListCellStyle.text => _AdCellTexts(ads: ads),
      _ => const SizedBox.shrink(), // 默认返回一个空组件
    };
  }
}

class _AdCellBanner extends StatelessWidget {
  const _AdCellBanner({required this.ads});

  final List<AdvertisementInfos> ads;

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> idx = ValueNotifier(0);
    return ads.isNotEmpty
        ? Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Container(
                decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
                // margin: margin,
                clipBehavior: Clip.hardEdge,
                child: CarouselSlider.builder(
                  itemCount: ads.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    return AdBaseCell.banner(ads[index]);
                  },
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                    aspectRatio: (332 / 180),
                    onPageChanged: (index, reason) {
                      idx.value = index;
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 10.w,
                right: 8.w,
                child: ValueListenableBuilder<int>(
                    valueListenable: idx,
                    builder: (context, value, child) {
                      return Container(
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  ads.length,
                                  (index) => Container(
                                        margin: EdgeInsets.only(right: 4.w),
                                        decoration: BoxDecoration(
                                          color: idx.value == index
                                              ? COLOR.hexColor('#9C78F2')
                                              : const Color.fromRGBO(
                                                  255, 255, 255, 0.2),
                                        ),
                                        width: 20.w,
                                        height: 2.w,
                                      ))));
                    }),
              )
            ],
          )
        : const SizedBox.shrink();
  }
}

class _AdCellSmallBanner extends StatelessWidget {
  const _AdCellSmallBanner({required this.ads});

  final List<AdvertisementInfos> ads;

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> idx = ValueNotifier(0);
    return ads.isNotEmpty
        ? Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Container(
                decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
                // margin: margin,
                clipBehavior: Clip.hardEdge,
                child: CarouselSlider.builder(
                  itemCount: ads.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    return AdBaseCell.banner(ads[index]);
                  },
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                    aspectRatio: (332 / 90),
                    onPageChanged: (index, reason) {
                      idx.value = index;
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 10.w,
                right: 8.w,
                child: ValueListenableBuilder<int>(
                    valueListenable: idx,
                    builder: (context, value, child) {
                      return Container(
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  ads.length,
                                  (index) => Container(
                                        margin: EdgeInsets.only(right: 4.w),
                                        decoration: BoxDecoration(
                                          color: idx.value == index
                                              ? COLOR.hexColor('#9C78F2')
                                              : const Color.fromRGBO(
                                                  255, 255, 255, 0.2),
                                        ),
                                        width: 20.w,
                                        height: 2.w,
                                      ))));
                    }),
              )
            ],
          )
        : const SizedBox.shrink();
  }
}

class _AdCellSquares extends StatelessWidget {
  const _AdCellSquares({required this.ads});

  final List<AdvertisementInfos> ads;

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr, 1.fr, 1.fr],
      rowSizes: List.filled((ads.length / 5).ceil(), auto),
      columnGap: 16.w,
      rowGap: 16.w,
      children: [
        ...ads.map((e) => AdBaseCell.appSquare(e)),
      ],
    );
  }
}

class _AdCellCircles extends StatelessWidget {
  const _AdCellCircles({required this.ads});

  final List<AdvertisementInfos> ads;

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr, 1.fr],
      rowSizes: List.filled((ads.length / 4).ceil(), auto),
      columnGap: 32.w,
      rowGap: 12.w,
      children: [
        ...ads.map((e) => AdBaseCell.appCircle(e)),
      ],
    );
  }
}

class _AdCellTexts extends StatelessWidget {
  const _AdCellTexts({required this.ads});

  final List<AdvertisementInfos> ads;

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr],
      rowSizes: List.filled((ads.length / 3).ceil(), auto),
      columnGap: 8.w,
      rowGap: 8.w,
      children: [
        ...ads.map((e) => AdBaseCell.text(e)),
      ],
    );
  }
}
