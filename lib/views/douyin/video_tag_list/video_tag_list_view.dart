import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/short_widget/video_base_cell.dart';
import 'package:tik_tok_app/components/short_widget/video_base_or_ad_cell.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/logger.dart';

import 'video_tag_list_controller.dart';

class VideoTagListPage extends StatelessWidget {
  const VideoTagListPage({super.key, required this.tagString});
  final String tagString;

  @override
  Widget build(BuildContext context) {
    final String title =
        tagString.startsWith('#') ? tagString.substring(1) : tagString;
    final VideoTagListController controller =
        Get.put(VideoTagListController(tagStr: title));

    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBarView(
        titleText: '#$title',
      ),
      body: Container(
        padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 10.w),
        child: Column(
          children: [
            SizedBox(
              height: 28.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 68.w,
                          height: 28.w,
                          decoration: BoxDecoration(
                            color: controller.loadType.value == 3
                                ? COLOR.color_f50d4b
                                : COLOR.white_10,
                            borderRadius: BorderRadius.circular(3.w),
                          ),
                          child: Center(
                            child: Text(
                              '最新作品',
                              style: TextStyle(
                                color: controller.loadType.value == 3
                                    ? COLOR.white
                                    : COLOR.white_80,
                                fontSize: 13.w,
                              ),
                            ),
                          ),
                        ).marginRight(10.w).onOpaqueTap(() {
                          controller.changeLoadType(3);
                        }),
                        Container(
                          width: 68.w,
                          height: 28.w,
                          decoration: BoxDecoration(
                            color: controller.loadType.value == 4
                                ? COLOR.color_f50d4b
                                : COLOR.white_10,
                            borderRadius: BorderRadius.circular(3.w),
                          ),
                          child: Center(
                            child: Text(
                              '最热作品',
                              style: TextStyle(
                                color: controller.loadType.value == 4
                                    ? COLOR.white
                                    : COLOR.white_80,
                                fontSize: 13.w,
                              ),
                            ),
                          ),
                        ).marginRight(10.w).onOpaqueTap(() {
                          controller.changeLoadType(4);
                        }),
                        Container(
                          width: 68.w,
                          height: 28.w,
                          decoration: BoxDecoration(
                            color: controller.loadType.value == 5
                                ? COLOR.color_f50d4b
                                : COLOR.white_10,
                            borderRadius: BorderRadius.circular(3.w),
                          ),
                          child: Center(
                            child: Text(
                              '最多喜欢',
                              style: TextStyle(
                                color: controller.loadType.value == 5
                                    ? COLOR.white
                                    : COLOR.white_80,
                                fontSize: 13.w,
                              ),
                            ),
                          ),
                        ).onOpaqueTap(() {
                          controller.changeLoadType(5);
                        }),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      ImageView(
                        src: AppImagePath.shi_pin_filtration,
                        width: 20.w,
                        height: 20.w,
                      ).marginRight(2.w),
                      Text(
                        '筛选',
                        style: TextStyle(color: COLOR.white, fontSize: 14.w),
                      ),
                    ],
                  ).onOpaqueTap(() {
                    _showFillterDialog(context, controller);
                  })
                ],
              ),
            ).marginBottom(10.w),
            Expanded(
              child: RefreshIndicator(
                  child: PagedMasonryGridView<int, dynamic>(
                    mainAxisSpacing: 8.w,
                    crossAxisSpacing: 8.w,
                    showNewPageProgressIndicatorAsGridChild: false,
                    showNewPageErrorIndicatorAsGridChild: false,
                    showNoMoreItemsIndicatorAsGridChild: false,
                    pagingController: controller.pagingController,
                    builderDelegate: PagedChildBuilderDelegate<dynamic>(
                      itemBuilder: (context, item, index) {
                        if (item is VideoBaseModel) {
                          if (item.videoMark == 1) {
                            return VideoBaseOrAdCell.small(item);
                          } else {
                            return VideoBaseOrAdCell.bigVertical(item);
                          }
                        } else if (item is InsertAdPlaceHolderModel) {
                          return InsertAd.fromPlaceholder(
                            item,
                            width: VideoBaseCell.smallWidth,
                            height: VideoBaseCell.smallImageHeight,
                            hasTitle: true,
                          );
                        }
                        return const SizedBox.shrink();
                      },
                      noItemsFoundIndicatorBuilder: (context) => const NoData(),
                      noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    ),
                    gridDelegateBuilder: (int childCount) {
                      return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2);
                    },
                  ),
                  onRefresh: () async {
                    controller.pagingController.refresh();
                  }),
            )
          ],
        ),
      ),
    );
  }

  _showFillterDialog(BuildContext context, VideoTagListController logic) {
    showDialog(
      context: context,
      barrierDismissible: true,
      useSafeArea: false,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (BuildContext context) {
        return Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -1),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: ModalRoute.of(context)!.animation!,
                    curve: Curves.easeOutQuart,
                  ),
                ),
                child: Container(
                  width: 360.w,
                  height: kToolbarHeight + 250.w + 64.w,
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  decoration: const BoxDecoration(color: COLOR.color_161824),
                  child: Scaffold(
                    appBar: AppBar(
                      title: TextView(
                          text: '精确筛选',
                          fontSize: 17.w,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                      automaticallyImplyLeading: false,
                      actions: [
                        TextView(
                          text: '确定',
                          fontSize: 13.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.w500,
                        ).onOpaqueTap(() {
                          logic.confirmAction();
                          Navigator.pop(context);
                        }),
                      ],
                    ),
                    body: Container(
                      color: COLOR.color_161824,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextView(
                                  text: '视频时长',
                                  fontSize: 16.w,
                                  color: COLOR.white)
                              .marginVertical(10.w),
                          Expanded(
                            child: Obx(
                              () => GridView.count(
                                crossAxisCount: 4,
                                childAspectRatio: 78 / 30,
                                mainAxisSpacing: 7.w,
                                crossAxisSpacing: 8.w,
                                children:
                                    logic.timeList.mapIndexed((index, item) {
                                  return Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: logic.playTimeType.value == index
                                          ? COLOR.color_f50d4b
                                          : COLOR.white.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(2.w),
                                    ),
                                    child: TextView(
                                      text: item,
                                      fontSize: 12.w,
                                      color: COLOR.white,
                                    ),
                                  ).onOpaqueTap(() {
                                    logic.playTimeType.value = index;
                                  });
                                }).toList(),
                              ),
                            ),
                          ),
                          TextView(
                                  text: '发布时间',
                                  fontSize: 16.w,
                                  color: COLOR.white)
                              .marginVertical(10.w),
                          Expanded(
                            child: Obx(
                              () => GridView.count(
                                crossAxisCount: 4,
                                childAspectRatio: 78 / 30,
                                mainAxisSpacing: 7.w,
                                crossAxisSpacing: 8.w,
                                children:
                                    logic.dayList.mapIndexed((index, item) {
                                  return Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: logic.createdType.value == index
                                          ? COLOR.color_f50d4b
                                          : COLOR.white.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(2.w),
                                    ),
                                    child: TextView(
                                      text: item,
                                      fontSize: 12.w,
                                      color: COLOR.white,
                                    ),
                                  ).onOpaqueTap(() {
                                    logic.createdType.value = index;
                                  });
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
