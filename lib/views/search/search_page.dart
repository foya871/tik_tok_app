import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/ad_cells/ad_list_cell.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/search/search_rank_model.dart';
import 'package:tik_tok_app/modules/specials/module.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/search/comon_header.dart';

import '../../model/search/hot_search_word_model.dart';
import '../../utils/enum.dart';
import 'search_page_controller.dart';

class SearchPage extends StatelessWidget {
  var logic = Get.put(SearchPageController());

  SearchPage({super.key});

  _buildAppBarView() {
    return AppBar(
      titleSpacing: 0,
      leading: Icon(
        Icons.arrow_back_ios,
        color: AppColor.white,
        size: 15.r,
      ).onTap(() => Get.back()),
      title: SearchViewCommonHeader(
          editingController: logic.searchTextController,
          onSearch: () {
            logic.startToSearch(
              logic.searchTextController.text,
            );
          }),
    );
  }

  _buildbodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SpecialsModule(),
          20.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextView(
                text: "历史搜索",
                color: AppColor.white.withValues(alpha: 0.5),
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              const Text(
                '清除',
                style: TextStyle(
                    color: COLOR.white_60, fontWeight: FontWeight.w500),
              ).onTap(() => logic.clearHistory())
            ],
          ),
          10.verticalSpace,
          _buildSearchHistory(),
          20.verticalSpace,
          TextView(
            text: "猜你想搜",
            color: AppColor.white,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          9.verticalSpace,
          _buildGuessSearchWord(),
          SizedBox(
            height: 10.h,
          ),
          AdListCell.smallBanner(AdPlaceNameEnum.SEARCH_PAGE)
              .marginBottom(20.h),
          Row(
            children: [
              Image(
                  height: 24.h,
                  width: 68.w,
                  fit: BoxFit.fitWidth,
                  image: const AssetImage(
                      AppImagePath.search_ic_hot_search_title)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "更多",
                    style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColor.white.withValues(alpha: 0.5)),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 13.w,
                    color: AppColor.white.withValues(alpha: 0.5),
                  ),
                ],
              ).onTap(() => Get.toNamed(Routes.douyin_hot)),
            ],
          ),
          10.verticalSpace,
          Obx(() {
            return logic.hotWord.value.isEmpty
                ? const SizedBox.shrink()
                : Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: COLOR.white_10, width: 1),
                        borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        image: const DecorationImage(
                            image: AssetImage(AppImagePath.icons_ic_gradient),
                            fit: BoxFit.fill)),
                    padding: EdgeInsets.symmetric(vertical: 10.w),
                    child: Column(
                      children: logic.hotWord.asMap().entries.map((en) {
                        return buildDouyinRank(en);
                      }).toList(),
                    ),
                  );
          }),
          20.verticalSpace,
        ],
      ),
    ).marginSymmetric(horizontal: 14.w, vertical: 10.w);
  }

  _buildSearchHistory() {
    print("_buildSearchHistory");
    return GetBuilder<SearchPageController>(
        id: "history",
        builder: (logic) {
          return logic.history.isEmpty
              ? Container(
                  padding: const EdgeInsets.only(top: 10),
                  alignment: Alignment.center,
                  child: const Text(
                    "暂无历史记录",
                    style: TextStyle(fontSize: 13, color: COLOR.white_80),
                  ),
                )
              : Wrap(
                  spacing: 9.w,
                  runSpacing: 6.w,
                  alignment: WrapAlignment.start,
                  children: logic.history
                      .map((e) => Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppBgView(
                                height: 32.w,
                                radius: 2.w,
                                backgroundColor: COLOR.white_10,
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                text: e,
                                textColor: COLOR.white_80,
                                textSize: 13.w,
                              )
                            ],
                          ).onOpaqueTap(() {
                            logic.startToSearch(e);
                          }))
                      .toList(),
                );
        });
  }

  _buildGuessSearchWord() {
    return Obx(() => Wrap(
          spacing: 22.w,
          runSpacing: 9.h,
          children: List.generate(logic.guessSearchWord.length, (index) {
            final hotTitle = logic.guessSearchWord[index];
            return SizedBox(
              width: 144.w,
              child: Text(
                hotTitle ?? "",
                style: TextStyle(
                    fontSize: 15.sp,
                    color: COLOR.white_80,
                    fontWeight: FontWeight.w500),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ).onTap(() {
              logic.startToSearch(hotTitle ?? "");
            });
          }),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: _buildbodyView(),
    );
  }

  Widget buildDouyinRank(MapEntry<int, dynamic> item) {
    var value = item.value as HotSearchWordModel;
    late Widget ind;
    switch (item.key) {
      case 0:
        ind = Image.asset(
          AppImagePath.search_ic_rank_one,
          width: 14.w,
        );
        break;
      case 1:
        ind = Image.asset(
          AppImagePath.search_ic_rank_two,
          width: 14.w,
        );
        break;
      case 2:
        ind = Image.asset(
          AppImagePath.search_ic_rank_three,
          width: 14.w,
        );
        break;
      default:
        ind = Text(
          "${item.key + 1}",
          style: TextStyle(
              fontSize: 14.sp,
              color: COLOR.white_50,
              fontWeight: FontWeight.w700),
        );
        break;
    }
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
      width: 332.w,
      child: Row(
        children: [
          Container(
            width: 18.w,
            alignment: Alignment.center,
            child: ind,
          ),
          8.horizontalSpace,
          SizedBox(
            width: 225.w,
            child: Text(
              value.keyWord ?? "",
              style: TextStyle(
                  fontSize: 15.sp,
                  color: COLOR.white_80,
                  fontWeight: FontWeight.w500),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          5.horizontalSpace,
          const Spacer(),
          Text(
            Utils.numFmt(value.searchNum ?? 0),
            style: TextStyle(
                fontSize: 12.sp,
                color: AppColor.white.withValues(alpha: 0.5),
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    ).onTap(() {
      logic.startToSearch(value.keyWord ?? "");
    });
  }

  Widget buildUpRank(MapEntry<int, dynamic> item) {
    var value = item.value as BloggerRank;
    late Widget ind;
    switch (item.key) {
      case 0:
        ind = Image.asset(
          AppImagePath.search_ic_rank_one,
          width: 19.w,
        );
        break;
      case 1:
        ind = Image.asset(
          AppImagePath.search_ic_rank_two,
          width: 19.w,
        );
        break;
      case 2:
        ind = Image.asset(
          AppImagePath.search_ic_rank_three,
          width: 19.w,
        );
        break;
      default:
        ind = Text(
          "${item.key + 1}",
          style: TextStyle(fontSize: 14.sp, color: AppColor.white),
        );
        break;
    }
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_161616,
        borderRadius: BorderRadius.circular(4.r),
      ),
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(vertical: 7.h),
      width: 332.w,
      child: Row(
        children: [
          Container(
            width: 40.w,
            alignment: Alignment.center,
            child: ind,
          ),
          ImageView(
            src: value.logo ?? '',
            width: 32.r,
            height: 32.r,
            borderRadius: BorderRadius.circular(16.r),
          ),
          7.horizontalSpace,
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    value.nickName ?? '',
                    style: TextStyle(fontSize: 15.sp, color: AppColor.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                5.horizontalSpace,
                Container(
                  decoration: BoxDecoration(
                    color: AppColor.color_fb003e,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: Text(
                    "热",
                    style: TextStyle(fontSize: 12.sp, color: AppColor.white),
                  ),
                ),
              ],
            ),
          ),
          5.horizontalSpace,
          Text(
            "${Utils.numFmt(value.bu ?? 0)}观看",
            style: TextStyle(
                fontSize: 12.sp, color: AppColor.white.withValues(alpha: 0.5)),
          ),
        ],
      ),
    ).onTap(() {
      Get.toUserPage(userId: value.userId ?? 0);
    });
  }

  Widget buildDouyinWeekRank(MapEntry<int, dynamic> item) {
    var value = item.value as VideoRank;
    late Widget ind;
    switch (item.key) {
      case 0:
        ind = Image.asset(
          AppImagePath.search_ic_rank_one,
          width: 19.w,
        );
        break;
      case 1:
        ind = Image.asset(
          AppImagePath.search_ic_rank_two,
          width: 19.w,
        );
        break;
      case 2:
        ind = Image.asset(
          AppImagePath.search_ic_rank_three,
          width: 19.w,
        );
        break;
      default:
        ind = Text(
          "${item.key + 1}",
          style: TextStyle(fontSize: 14.sp, color: AppColor.white),
        );
        break;
    }
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_161616,
        borderRadius: BorderRadius.circular(4.r),
      ),
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(vertical: 7.h),
      width: 332.w,
      child: Row(
        children: [
          Container(
            width: 40.w,
            alignment: Alignment.center,
            child: ind,
          ),
          ImageView(
            src: value.coverImg ?? '',
            width: 38.r,
            height: 49.r,
            borderRadius: BorderRadius.circular(4.r),
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value.title ?? '',
                  style: TextStyle(fontSize: 15.sp, color: AppColor.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value.getTags(),
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.white.withValues(alpha: 0.5)),
                ),
              ],
            ),
          ),
          5.horizontalSpace,
          Text(
            "${Utils.numFmt(value.watchNum ?? 0)}观看",
            style: TextStyle(
                fontSize: 12.sp, color: AppColor.white.withValues(alpha: 0.5)),
          ),
        ],
      ),
    ).onTap(() {
      Get.toVideoPlayByVideoId(videoId: value.videoId ?? 0);
    });
  }
}
