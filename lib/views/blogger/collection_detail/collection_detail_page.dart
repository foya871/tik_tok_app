import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/auto_refresh/auto_refresh_view.dart';
import '../../../model/blogger/collection_video_model.dart';
import '../../../utils/utils.dart';
import 'collection_detail_logic.dart';
import 'collection_detail_state.dart';

class CollectionDetailPage extends StatefulWidget {
  const CollectionDetailPage({super.key});

  @override
  State<CollectionDetailPage> createState() => _CollectionDetailPageState();
}

class _CollectionDetailPageState extends State<CollectionDetailPage> {
  final CollectionDetailLogic logic = Get.put(CollectionDetailLogic());
  final CollectionDetailState state = Get.find<CollectionDetailLogic>().state;

  @override
  void dispose() {
    Get.delete<CollectionDetailLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Obx(() {
            return Image.asset(
              state.model.value.favorites == 0
                  ? AppImagePath.search_ic_cel_collected
                  : AppImagePath.search_ic_cel_collect,
              width: 24.r,
              height: 24.r,
            );
          }),
          SizedBox(
            width: 15.r,
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10.r),
            child: Row(
              children: [
                Obx(() {
                  return ImageView(
                    src: state.model.value.coverImg ?? '',
                    width: 120.r,
                    height: 120.r,
                    borderRadius: BorderRadius.circular(4.r),
                  );
                }),
                10.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            AppImagePath.search_ic_cell_collection,
                            width: 18.r,
                            height: 18.r,
                          ),
                          Obx(() {
                            return Text(
                              state.model.value.choiceTitle ?? '',
                              style: TextStyle(
                                  fontSize: 15.sp, color: AppColor.white),
                            );
                          })
                        ],
                      ),
                      7.verticalSpace,
                      Obx(() {
                        return Text(
                          "${Utils.numFmt(state.model.value.watchNum ?? 0)}播放",
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColor.white.withValues(alpha: 0.5)),
                        );
                      }),
                      3.verticalSpace,
                      Obx(() {
                        return Text(
                          "共${state.model.value.videoNum ?? 0}部视频",
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColor.white.withValues(alpha: 0.5)),
                        );
                      }),
                      40.verticalSpace,
                    ],
                  ),
                )
              ],
            ),
          ),
          15.verticalSpace,
          GestureDetector(
            onTap: () => logic.showPayDialog(),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.color_fb003e,
                borderRadius: BorderRadius.circular(8.r),
              ),
              width: 332.w,
              alignment: Alignment.center,
              height: 40.h,
              child: Text(
                "购买合集",
                style: TextStyle(fontSize: 15.sp, color: AppColor.white),
              ),
            ),
          ),
          15.verticalSpace,
          Divider(
            height: 1.r,
            color: AppColor.white.withValues(alpha: 0.1),
          ),
          15.verticalSpace,
          Expanded(
            child: Obx(() {
              return AutoRefreshView(
                controller: state.refreshController,
                refreshListener: state.refreshListener,
                onRefresh: () => logic.loadCollection(true),
                onLoading: () => logic.loadCollection(false),
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 3.r,
                    runSpacing: 3.r,
                    children: state.data
                        .map((item) => buildCollectionCell(item, tap: () {
                              final items = state.data
                                  .map((e) =>
                                      VideoBaseModel.fromJson(e.toJson()))
                                  .toList();
                              Get.toShortVideoPlay(
                                items,
                                initVideoId: item.videoId,
                              );
                            }))
                        .toList(),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget buildCollectionCell(CollectionVideoModel item, {VoidCallback? tap}) {
    return Stack(
      children: [
        ImageView(
          src: item.coverImg ?? '',
          width: 117.w,
          height: 156.h,
        ),
        Positioned(
          left: 5.r,
          bottom: 5.r,
          child: Row(
            children: [
              Image.asset(
                AppImagePath.search_ic_collect_play,
                width: 12.r,
              ),
              2.horizontalSpace,
              Text(
                "${item.watchNum ?? 0}",
                style: TextStyle(fontSize: 13.sp, color: AppColor.white),
              ),
            ],
          ),
        )
      ],
    ).onTap(() => tap?.call());
  }
}
