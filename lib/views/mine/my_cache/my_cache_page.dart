import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../components/text_view.dart';
import '../../../utils/m3u8_download/m3u8_download_record.dart';
import 'download_record_cell.dart';
import 'my_cache_page_controller.dart';

class MyCachePage extends GetView<MyCachePageController> {
  const MyCachePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      appBar: AppBar(
        backgroundColor: COLOR.black,
        title: const Text('我的下载'),
        actions: [
          TextView(
            text: "全部删除",
            fontSize: 15.w,
            color: Colors.white,
          ).onTap(() => controller.clearAll()),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return PagedMasonryGridView<int, M3u8DownloadRecord>(
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      showNewPageProgressIndicatorAsGridChild: false,
      showNewPageErrorIndicatorAsGridChild: false,
      showNoMoreItemsIndicatorAsGridChild: false,
      pagingController: controller.pagingVideoController,
      builderDelegate: PagedChildBuilderDelegate<M3u8DownloadRecord>(
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        itemBuilder: (context, item, index) {
          return DownloadRecordCell(record: item);
          // return VideoBaseOrAdCell.bigVertical(
          //   base,
          //   onTapVideo: () {
          //     if (item.isSuccess) {
          //       final records = controller.pagingVideoController.itemList ?? [];
          //       final bases = records
          //           .map((e) => VideoBaseModel.fromJson({
          //                 'videoId': e.videoId,
          //                 'coverImg': [e.cover],
          //                 'title': e.title,
          //                 'width': e.width,
          //                 'height': e.height
          //               }))
          //           .toList();
          //       Get.toShortVideoPlay(bases, idx: index);
          //     }
          //   },
          // );
        },
      ),
      gridDelegateBuilder: (int childCount) {
        return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2);
      },
    );
  }

  _buildItemView(M3u8DownloadRecord item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ImageView(
              src: item.cover,
              width: 168.w,
              height: 95.w,
              borderRadius: BorderRadius.circular(5.w),
              fit: BoxFit.fill,
            ),
            Positioned(
              right: 0.w,
              top: 0.w,
              child: item.videoType == 1
                  ? AppBgView(
                      width: 30.w,
                      height: 18.w,
                      backgroundColor: COLOR.color_FFC33C,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(5.w),
                        bottomLeft: Radius.circular(5.w),
                      ),
                      text: "VIP",
                      textSize: 12.w,
                      textColor: COLOR.color_090219,
                      fontWeight: FontWeight.bold,
                    )
                  : const SizedBox.shrink(),
            ),
            Positioned(
              bottom: 5,
              left: 5.w,
              right: 5.w,
              child: Row(
                children: [
                  ImageView(
                      src: AppImagePath.mine_cache_palyer,
                      width: 13.w,
                      height: 13.w),
                  5.horizontalSpace,
                  TextView(
                    text: Utils.numFmt(item.watchNum),
                    fontSize: 11.w,
                    color: Colors.white,
                  ),
                  const Spacer(),
                  TextView(
                    text: Utils.secondsToTime(item.playTime ?? 0),
                    fontSize: 11.w,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
        5.verticalSpace,
        TextView(
          text: item.title ?? "",
          fontSize: 13.w,
          color: Colors.white,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        5.verticalSpace,
        Row(
          children: [
            TextView(
              text: Utils.dateAgo(item.createdAt.timeZoneName),
              fontSize: 11.w,
              color: COLOR.color_8e8e93,
            ),
            const Spacer(),

            ///todo: 点赞数
            TextView(
              text: "点赞xxxx",
              fontSize: 11.w,
              color: COLOR.color_8e8e93,
            ),
          ],
        )
      ],
    );
  }
}
