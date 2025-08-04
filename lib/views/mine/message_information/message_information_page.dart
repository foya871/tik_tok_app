import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../assets/styles.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/mine/chat_list_message_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'message_information_page_controller.dart';

class MessageInformationPage extends StatefulWidget {
  const MessageInformationPage({super.key});

  @override
  State<MessageInformationPage> createState() => _MessageInformationPageState();
}

class _MessageInformationPageState extends State<MessageInformationPage>
    with WidgetsBindingObserver {
  final controller = Get.find<MessageInformationPageController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    if (controller.isOverlayVisible) {
      controller.overlayEntry?.remove();
      controller.isOverlayVisible = false;
      WidgetsBinding.instance.removeObserver(this);
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      if (controller.isOverlayVisible) {
        controller.overlayEntry?.remove();
        controller.isOverlayVisible = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "消息",
          textAlign: TextAlign.center,
          fontSize: 16.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: VisibilityDetector(
          key: const Key("message_page"),
          onVisibilityChanged: (visibilityInfo) {
            var visibleFraction = visibilityInfo.visibleFraction;
            if (visibleFraction == 0) {
              controller.overlayEntry?.remove();
              controller.overlayEntry = null;
              controller.isOverlayVisible = false;
            }
          },
          child: _bodyViews()),
    );
  }

  _bodyViews() {
    return Container(
      child: Column(
        children: [
          const Divider(
            color: COLOR.white_30,
            thickness: 1,
          ),
          SizedBox(height: 10.w),
          Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Image.asset(AppImagePath.mine_img_message_zan,
                      width: 52.w, height: 52.w),
                  TextView(text: "点赞", fontSize: 13.w, color: COLOR.white)
                      .marginTop(12.w),
                ],
              ).onTap(() => controller.onClick("赞和收藏")),
              Column(
                children: [
                  Image.asset(AppImagePath.mine_img_message_guanzhu,
                      width: 52.w, height: 52.w),
                  TextView(text: "关注", fontSize: 13.w, color: COLOR.white)
                      .marginTop(12.w),
                ],
              ).onTap(() => controller.onClick("新增关注")),
              Column(
                children: [
                  Image.asset(AppImagePath.mine_img_message_pingjia,
                      width: 52.w, height: 52.w),
                  TextView(text: "评价", fontSize: 13.w, color: COLOR.white)
                      .marginTop(12.w),
                ],
              ).onTap(() => controller.onClick("收到的评论")),
            ],
          ).marginHorizontal(38.w),
          SizedBox(height: 30.w),
          Flex(
            direction: Axis.horizontal,
            children: [
              SizedBox(width: 14.w),
              Image.asset(AppImagePath.mine_img_message_notice,
                  width: 48.w, height: 48.w),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(text: "系统通知", color: COLOR.white, fontSize: 13.w),
                    TextView(
                        text: "消息公告",
                        color: COLOR.color_999999,
                        fontSize: 12.w),
                  ],
                ),
              ),
              SizedBox(width: 14.w),
            ],
          ).onTap(() {
            controller.overlayEntry?.remove();
            controller.overlayEntry = null;
            controller.isOverlayVisible = false;
            controller.onClick("消息通知");
          }),
          Expanded(
            child: BaseRefreshWidget(controller,
                child: Obx(() => ListView.builder(
                      itemCount: controller.chatList.length,
                      itemBuilder: (context, index) {
                        return _buildDelItem(controller.chatList[index], index);
                      },
                    ))),
          ),
        ],
      ),
    );
  }

  _buildDelItem(ChatListMessageModel model, int index) {
    return Slidable(
      key: ValueKey("$index"),
      endActionPane: ActionPane(motion: const ScrollMotion(), children: [
        SlidableAction(
          backgroundColor: COLOR.color_f50d4b,
          foregroundColor: Colors.white,
          label: '删除',
          onPressed: (BuildContext context) {
            controller.overlayEntry?.remove();
            controller.overlayEntry = null;
            controller.isOverlayVisible = false;
            controller.chatList?.remove(model);
            controller.deleteItem(model.userId!);
          },
        ),
      ]),
      child: _chatItemView(model, index),
    );
  }

  _chatItemView(ChatListMessageModel model, int index) {
    return InkWell(
      onTap: () => controller.jumpChat(
          model.userId ?? 0, model.nickName ?? "", model.logo ?? ""),
      child: Container(
        margin: EdgeInsets.only(top: 18.w, left: 14.w, right: 14.w),
        child: Flex(
          direction: Axis.horizontal,
          children: [
            ImageView(
                src: model.logo ?? "",
                width: 48.w,
                height: 48.w,
                borderRadius: BorderRadius.circular(50.w)),
            SizedBox(width: 6.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                      text: model.nickName ?? "",
                      fontSize: 16.w,
                      color: COLOR.white),
                  TextView(
                      text: model.newMessage ?? "",
                      fontSize: 12.w,
                      color: COLOR.color_999999,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Column(
              children: [
                TextView(
                    text: Utils.dateAgo(model.newMessageDate ?? ""),
                    fontSize: 12.w,
                    color: COLOR.color_999999),
                Visibility(
                  visible: model.noReadNum! > 0,
                  child: IntrinsicWidth(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: 16.w,
                      ),
                      child: Container(
                        height: 16.w,
                        margin: EdgeInsets.only(top: 5.w),
                        color: COLOR.color_f50d4b,
                        child: Center(
                          child: TextView(
                              text: "${model.noReadNum}",
                              color: Colors.white,
                              fontSize: 11.w),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
