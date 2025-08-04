import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../model/message/message_notice_content_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'message_follow_page_controller.dart';

class MessageFollowPage extends StatefulWidget {
  const MessageFollowPage({super.key});

  @override
  State<MessageFollowPage> createState() => _MessageFollowPageState();
}

class _MessageFollowPageState extends State<MessageFollowPage> {
  final controller = Get.find<MessageFollowPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "关注",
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
    Future messageFollow(
        int toUserId, bool isAttention, MessageNoticeContentModel model) async {
      SmartDialog.showLoading(msg: "操作中..");
      final resp = await Api.messageFollowAttention(
          toUserId: toUserId, isAttention: isAttention);
      if (resp) {
        setState(() {
          model.isAttention = !isAttention;
        });
      }
      SmartDialog.dismiss();
    }

    return Container(
      margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.w),
      child: Column(
        children: [
          Flex(
            direction: Axis.horizontal,
            children: [
              ImageView(
                src: model.producerLogo ?? "",
                width: 44.w,
                height: 44.w,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(50.w),
                defaultPlace: AppImagePath.app_default_avatar,
              ).onTap(() => controller.jumpBlogger(model.producerUserId ?? 0)),
              SizedBox(width: 8.w),
              Expanded(
                child: SizedBox(
                  height: 44.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flex(
                        direction: Axis.horizontal,
                        children: [
                          TextView(
                            text: model.producerName ?? "",
                            color: COLOR.white_80,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: 6.w),
                          TextView(
                            text: "TA关注了你",
                            color: COLOR.white_60,
                            fontSize: 14.w,
                          ),
                        ],
                      ),
                      TextView(
                        text: Utils.dateAgo(model.createdAt ?? ""),
                        color: COLOR.white_60,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ).onTap(
                    () => controller.jumpBlogger(model.producerUserId ?? 0)),
              ),
              Container(
                width: 62.w,
                height: 28.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: model.isAttention == true
                        ? COLOR.white_10
                        : COLOR.color_f50d4b),
                child: TextView(
                  text: model.isAttention == true ? "已关注" : "关注",
                  fontSize: 13.w,
                  color:
                      model.isAttention == true ? COLOR.white_60 : COLOR.white,
                ),
              ).onTap(
                () {
                  messageFollow(
                      model.producerUserId!, model.isAttention!, model);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
