import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/message/message_notice_content_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'message_likesCollection_page_controller.dart';

class MessageLikesCollectionPage
    extends GetView<MessageLikesCollectionPageController> {
  const MessageLikesCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "点赞",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
            child: BaseRefreshWidget(
          controller,
          child: PagedListView<int, MessageNoticeContentModel>(
            addAutomaticKeepAlives: true,
            pagingController: controller.pagingController,
            builderDelegate:
                PagedChildBuilderDelegate<MessageNoticeContentModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => _itemView(item),
            ),
          ),
        )),
      ],
    );
  }

  _itemView(MessageNoticeContentModel model) {
    return Container(
      margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.w),
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        direction: Axis.horizontal,
        children: [
          ImageView(
            src: model.producerLogo ?? "",
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(50.w),
            defaultPlace: AppImagePath.app_default_avatar,
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flex(
                  direction: Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: model.producerName ?? "",
                      color: COLOR.white_80,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                    ),
                    TextView(
                      text: "点赞了",
                      color: Colors.white60,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                    ).marginLeft(7.w),
                  ],
                ),
                TextView(
                  text: Utils.dateAgo(model.createdAt ?? ""),
                  color: COLOR.white_60,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.start,
                ).marginTop(2.w),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
                  decoration: BoxDecoration(
                    color: COLOR.white_10,
                    borderRadius: BorderRadius.all(Radius.circular(4.w)),
                  ),
                  child: Flex(
                    direction: Axis.horizontal,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ImageView(
                            src: model.quoteMsg?.quoteSubImg ?? "",
                            width: 48.w,
                            height: 48.w,
                            borderRadius: BorderRadius.circular(4.w),
                          ),
                          Visibility(
                            visible: model.quoteMsg?.quoteSubImgType == 1,
                            child: Image.asset(AppImagePath.player_player_start,
                                width: 14.w, height: 14.w),
                          ),
                        ],
                      ),
                      SizedBox(width: 10.w),
                      TextView(
                        text: model.quoteMsg?.quoteSubType == 1
                            ? "[我的视频]"
                            : model.quoteMsg?.quoteSubType == 2
                                ? "[我的视频帖子]"
                                : model.quoteMsg?.quoteSubType == 3
                                    ? "[我的社区]"
                                    : model.quoteMsg?.quoteSubType == 4
                                        ? "[我的评论]"
                                        : "",
                        color: COLOR.white_60,
                        fontSize: 14.w,
                      ),
                      TextView(
                        text: model.quoteMsg?.quoteSubContent ?? "",
                        color: COLOR.white_60,
                        fontSize: 14.w,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ).marginTop(11.w).onTap(() {
                  if (model.quoteMsg?.quoteSubLinkType == 2) {
                    Get.toCommunityDetailById(model.quoteMsg!.quoteSubId!);
                  } else if (model.quoteMsg?.quoteSubLinkType == 1) {
                    ///跳视频详情
                  }
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
