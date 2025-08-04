import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/aspect_video_view.dart';
import 'package:tik_tok_app/components/short_widget/video_base_cell.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/search/widgets/video_result_page_controller.dart';

import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/utils/color.dart';

// @ApiModelProperty("搜索类型：1、短视频 2、帖子 3、长视频 4、漫画 5、小说 6、写真 7、闲聊骚")
// @Min(1)
// @Max(7)
// private Integer searchType = 1;

class VideoResultPage extends StatelessWidget {
  final String keyWord;
  final bool isShortVideo;

  const VideoResultPage({
    super.key,
    required this.keyWord,
    required this.isShortVideo,
  });

  Widget _buildVideoCell(
      VideoBaseModel item, VideoResultPageController controller) {
    return GestureDetector(
      onTap: () {
        if (item.videoMark == 1) {
          Get.toVideoPlayByVideoId(videoId: item.videoId);
        } else {
          final convertVideos = controller.pagingController.itemList!
              .whereType<VideoBaseModel>()
              .where((e) => e.videoMark == 2)
              .toList();
          Get.toShortVideoPlay(convertVideos, initVideoId: item.videoId);
        }
      },
      behavior: HitTestBehavior.opaque,
      child: AspectVideoView(
        item: item,
        width: 162.w,
        height: item.videoMark == 1 ? 98 : 229,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: VideoResultPageController(keyWord, isShortVideo),
        tag: "video_result_page_$isShortVideo",
        builder: (_) {
          return Column(
            children: [
              _buildLoadTypeWidget(_),
              Expanded(
                  child: RefreshIndicator(
                // controller: _.refreshController,
                // onRefresh: () async {
                //   // await _.loadData(1);
                //    _.pagingController.refresh();
                // },
                onRefresh: () => Future.sync(
                  () => _.pagingController.refresh(),
                ),
                child: PagedMasonryGridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12.w,
                  crossAxisSpacing: 8.w,
                  // scrollController: _.scrollController,
                  padding: EdgeInsets.only(top: 20.w, right: 15.w, left: 15.w),
                  pagingController: _.pagingController,
                  addAutomaticKeepAlives: true,
                  builderDelegate: PagedChildBuilderDelegate<VideoBaseModel?>(
                    firstPageProgressIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    newPageProgressIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    noMoreItemsIndicatorBuilder: (context) =>
                        const SizedBox.shrink(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) {
                      return item == null
                          ? InsertAd(
                              adress: AdPlaceNameEnum.VIDEO_LIST_INSERT,
                              height: isShortVideo
                                  ? VideoBaseCell.bigVerticalImageHeight
                                  : VideoBaseCell.smallImageHeight,
                              width: VideoBaseCell.smallWidth,
                              hasTitle: true,
                            )
                          : _buildVideoCell(item, _);
                    },
                  ),
                ),
              ))
            ],
          );
        });
  }

  Widget _buildLoadTypeWidget(VideoResultPageController _) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: _.loadType == 1 ? COLOR.color_f50d4b : COLOR.white_10,
                borderRadius: BorderRadius.all(Radius.circular(2.r))),
            child: Text(
              "最新",
              style: TextStyle(fontSize: 13.sp, color: COLOR.white),
            ),
          ).onOpaqueTap(() {
            if (_.loadType != 1) {
              _.loadType = 1;
              // _.loadData(1);
              _.update();
              // _.refreshController.callRefresh();

              _.pagingController.refresh();
            }
          }),
          10.w.horizontalSpace,
          Container(
            width: 62.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: _.loadType == 2 ? COLOR.color_f50d4b : COLOR.white_10,
                borderRadius: BorderRadius.all(Radius.circular(2.r))),
            child: Text(
              "最热",
              style: TextStyle(fontSize: 13.sp, color: COLOR.white),
            ),
          ).onOpaqueTap(() {
            if (_.loadType != 2) {
              _.loadType = 2;
              _.update();
              // _.refreshController.callRefresh();
              _.pagingController.refresh();
            }
          }),
        ],
      ),
    );
  }
}
