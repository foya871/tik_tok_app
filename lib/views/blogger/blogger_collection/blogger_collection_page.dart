import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/ad_banner/ad_banner.dart';
import 'package:tik_tok_app/components/auto_refresh/auto_refresh_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../model/blogger/collection_cell_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';
import 'blogger_collection_logic.dart';
import 'blogger_collection_state.dart';

///合集
class BloggerCollectionPage extends StatelessWidget {
  final BloggerCollectionLogic logic = Get.put(BloggerCollectionLogic());
  final BloggerCollectionState state = Get.find<BloggerCollectionLogic>().state;

  BloggerCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h, left: 10.w, right: 10.w),
      child: Column(
        children: [
          10.verticalSpace,
          AdBanner(
            adress: AdPlaceNameEnum.NDD_BANNER,
            height: 180.h,
          ),
          10.verticalSpace,
          TabBar(
            dividerColor: AppColor.transparent,
            controller: logic.tabController,
            indicator: const BoxDecoration(),
            labelPadding: EdgeInsets.zero,
            tabs: state.tabs
                .asMap()
                .entries
                .map((tab) => buildTabItem(tab))
                .toList(),
          ),
          10.verticalSpace,
          Expanded(
            child: Obx(() {
              return AutoRefreshView(
                controller: state.refreshController,
                refreshListener: state.refreshListener,
                onRefresh: () => logic.loadCollection(true),
                onLoading: () => logic.loadCollection(false),
                child: ListView.separated(
                  itemBuilder: (context, index) =>
                      buildCollectionCell(state.data[index]),
                  separatorBuilder: (context, index) => 10.verticalSpace,
                  itemCount: state.data.length,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget buildTabItem(MapEntry<int, String> tab) {
    return Obx(() {
      return Container(
        decoration: BoxDecoration(
          color: tab.key == state.tabIndex.value
              ? AppColor.color_fb003e
              : AppColor.white.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(4.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        child: Text(
          tab.value,
          style: TextStyle(fontSize: 14.sp, color: AppColor.white),
        ),
      );
    });
  }

  Widget buildCollectionCell(CollectionCellModel item) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ImageView(
          src: item.coverImg ?? '',
          width: 332.w,
          height: 116.h,
          borderRadius: BorderRadius.circular(4.r),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.color_cd944b,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4.r),
                  bottomRight: Radius.circular(4.r)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
            child: Text(
              "${Utils.dateFmt(item.lastUpdateWorkAt ?? '')}上架",
              style: TextStyle(fontSize: 11.sp, color: AppColor.white),
            ),
          ),
        ),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AppImagePath.search_ic_cell_collection,
                  width: 16.r,
                  height: 16.r,
                ),
                3.horizontalSpace,
                Text(
                  item.choiceTitle ?? '',
                  style: TextStyle(fontSize: 16.sp, color: AppColor.white),
                ),
              ],
            ),
            3.verticalSpace,
            Container(
              decoration: BoxDecoration(
                color: AppColor.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              child: Text(
                "共${item.videoNum ?? 0}部影片",
                style: TextStyle(fontSize: 13.sp, color: AppColor.white),
              ),
            ),
            3.verticalSpace,
            Text(
              "${Utils.numFmt(item.watchNum ?? 0)}次播放",
              style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColor.white.withValues(alpha: 0.5)),
            ),
          ],
        )
      ],
    ).onTap(() {
      Get.toCollectionDetail(choiceId: item.choiceId ?? 0);
    });
  }
}
