import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/search/hot_search_word_model.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'hot_search_rank_logic.dart';
import 'hot_search_rank_state.dart';

class HotSearchRankPage extends StatefulWidget {
  const HotSearchRankPage({super.key});

  @override
  State<HotSearchRankPage> createState() => _HotSearchRankPageState();
}

class _HotSearchRankPageState extends State<HotSearchRankPage> {
  final HotSearchRankLogic logic = Get.put(HotSearchRankLogic());
  final HotSearchRankState state = Get.find<HotSearchRankLogic>().state;

  @override
  void dispose() {
    Get.delete<HotSearchRankLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.transparent,
          title: Image(
              height: 24.h,
              width: 68.w,
              fit: BoxFit.fitWidth,
              image: const AssetImage(AppImagePath.search_ic_hot_search_title)),
          leading: Icon(
            Icons.arrow_back_ios,
            color: AppColor.white,
            size: 15.r,
          ).onTap(() => Get.back()),
        ),
        extendBodyBehindAppBar: false,
        body: EasyRefresh(
          controller: state.refreshController,
          onRefresh: () async => logic.pagingController.refresh(),
          child: PagedListView<int, HotSearchWordModel>(
            padding: const EdgeInsets.only(top: 10),
            addAutomaticKeepAlives: true,
            pagingController: logic.pagingController,
            builderDelegate: PagedChildBuilderDelegate<HotSearchWordModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return buildDouyinRank(MapEntry(index, item));
              },
            ),
          ),
        ));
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
      // Get.back(result: value.keyWord??"");
      logic.startToSearch(value.keyWord ?? "");
    });
  }

  // Widget buildUpRank(MapEntry<int, dynamic> item) {
  //   var value = item.value as BloggerRank;
  //   return Container(
  //     margin: EdgeInsets.only(top: 15.h, right: 10.w, left: 10.w),
  //     width: 332.w,
  //     child: Row(
  //       children: [
  //         Container(
  //           width: 40.w,
  //           alignment: Alignment.center,
  //           child: Text(
  //             "${item.key + 1}",
  //             style: TextStyle(
  //                 fontSize: 14.sp,
  //                 color:
  //                     item.key >= 3 ? AppColor.white : AppColor.color_ffcc00),
  //           ),
  //         ),
  //         ImageView(
  //           src: value.logo ?? '',
  //           width: 32.r,
  //           height: 32.r,
  //           borderRadius: BorderRadius.circular(16.r),
  //         ),
  //         7.horizontalSpace,
  //         Expanded(
  //           child: Row(
  //             children: [
  //               Flexible(
  //                 child: Text(
  //                   value.nickName ?? '',
  //                   style: TextStyle(fontSize: 15.sp, color: AppColor.white),
  //                   maxLines: 1,
  //                   overflow: TextOverflow.ellipsis,
  //                 ),
  //               ),
  //               5.horizontalSpace,
  //               Container(
  //                 decoration: BoxDecoration(
  //                   color: AppColor.color_fb003e,
  //                   borderRadius: BorderRadius.circular(2.r),
  //                 ),
  //                 padding: EdgeInsets.symmetric(horizontal: 2.w),
  //                 child: Text(
  //                   "热",
  //                   style: TextStyle(fontSize: 12.sp, color: AppColor.white),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Text(
  //           "${Utils.numFmt(value.bu ?? 0)}观看",
  //           style: TextStyle(
  //               fontSize: 12.sp, color: AppColor.white.withValues(alpha: 0.5)),
  //         ),
  //       ],
  //     ),
  //   ).onTap(() {
  //     Get.toUserPage(userId: value.userId ?? 0);
  //   });
  // }
  //
  // Widget buildDouyinWeekRank(MapEntry<int, dynamic> item) {
  //   var value = item.value as VideoRank;
  //
  //   return Container(
  //     margin: EdgeInsets.only(top: 15.h, right: 10.w, left: 10.w),
  //     width: 332.w,
  //     child: Row(
  //       children: [
  //         Container(
  //           width: 40.w,
  //           alignment: Alignment.center,
  //           child: Text(
  //             "${item.key + 1}",
  //             style: TextStyle(
  //                 fontSize: 14.sp,
  //                 color:
  //                     item.key >= 3 ? AppColor.white : AppColor.color_ffcc00),
  //           ),
  //         ),
  //         ImageView(
  //           src: value.coverImg ?? '',
  //           width: 66.r,
  //           height: 85.r,
  //           borderRadius: BorderRadius.circular(4.r),
  //         ),
  //         10.horizontalSpace,
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 value.title ?? '',
  //                 style: TextStyle(fontSize: 15.sp, color: AppColor.white),
  //                 maxLines: 1,
  //                 overflow: TextOverflow.ellipsis,
  //               ),
  //               Text(
  //                 value.getTags(),
  //                 style: TextStyle(
  //                     fontSize: 12.sp,
  //                     color: AppColor.white.withValues(alpha: 0.5)),
  //               ),
  //               SizedBox(
  //                 height: 15.h,
  //               ),
  //               // Row(
  //               //   children: [
  //               //     Text(value.playTime ?? '',style: TextStyle(fontSize: 12.sp,color: AppColor.white.withValues(alpha: 0.5)),),
  //               //     10.horizontalSpace,
  //               //     Row(
  //               //       children: [
  //               //         Image.asset(AppImagePath.search_ic_collected,width: 13.w,),
  //               //         3.horizontalSpace,
  //               //         Text(value.likes ?? '',style: TextStyle(fontSize: 12.sp,color: AppColor.white.withValues(alpha: 0.5)),),
  //               //       ],
  //               //     ),
  //               //   ],
  //               // ),
  //             ],
  //           ),
  //         ),
  //         5.horizontalSpace,
  //         Text(
  //           "${Utils.numFmt(value.watchNum ?? 0)}观看",
  //           style: TextStyle(
  //               fontSize: 12.sp, color: AppColor.white.withValues(alpha: 0.5)),
  //         ),
  //       ],
  //     ),
  //   ).onTap(() {
  //     Get.toVideoPlayByVideoId(videoId: value.videoId ?? 0);
  //   });
  // }
}
