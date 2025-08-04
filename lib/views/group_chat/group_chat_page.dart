import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/group_chat/group_chat_controller.dart';
import 'package:tik_tok_app/views/group_chat/views/message_view.dart';
import 'package:tik_tok_app/views/group_chat/views/receive_red_envelopes_dialog.dart';
import 'package:tik_tok_app/views/group_chat/views/red_envelopes_tip_view.dart';
import 'package:tik_tok_app/views/group_chat/views/send_red_envelopes_dialog.dart';

class GroupChatPage extends GetView<GroupChatController> {
  const GroupChatPage({super.key});

  _buildDisbandDialog() {
    return BaseConfirmDialog(
      titleText: controller.isOwner.value ? "确定要解散该群聊" : "确定要退出该群聊",
      cancelText: "取消",
      cancelBorderRadius: BorderRadius.circular(6.w),
      confirmText: "确定",
      confirmBorderRadius: BorderRadius.circular(6.w),
      onConfirm: () {
        if (controller.isOwner.value) {
          controller.networkForGroupChatDisband();
        } else {
          controller.networkForGroupChatExit();
        }
      },
    ).show();
  }

  _buildTopMessage() {
    return AppBgView(
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
      child: TextView(
        text: controller.announcement.value?.content ?? "",
        color: COLOR.color_f50d4b,
        fontSize: 11.w,
      ),
    );
  }

  _buildInputView() {
    return SizedBox(
      height: 60.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppBgView(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
            width: 278.w,
            height: 42.w,
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(42.w / 2),
            child: TextField(
              focusNode: controller.textInputFocusNode,
              minLines: 1,
              maxLines: 10,
              controller: controller.inputController,
              style: TextStyle(fontSize: 13.w, color: Colors.white),
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '聊骚快人一步，请勇于发言',
                hintStyle: TextStyle(color: COLOR.color_999999, fontSize: 14.w),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
              ),
            ),
          ),
          8.w.horizontalSpace,
          EasyButton.child(
            ImageView(
              src: AppImagePath.chat_text_send,
              width: 48.w,
              height: 28.w,
            ),
            width: 48.w,
            height: 28.w,
            onTap: () async {
              await controller.sendTextMesage();
            },
          )
        ],
      ),
    );
  }

  _checkCanSend(Function complete) {
    final UserService userService = Get.find();
    // VIP和群主可以发言
    if (userService.isVIP || controller.isOwner.value == true) {
      complete();
    } else {
      showAlertDialog(
        Get.context!,
        title: "温馨提示",
        message: "会员用户才可以发言，请开通会员",
        rightText: "开会员",
        onRightButton: () => Get.toVip(),
      );
    }
  }

  _buildMessageSendView() {
    return SafeArea(
      child: SizedBox(
        height: 60.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppBgView(
              height: 42.w,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 17.w),
              width: 240.w,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(42.w / 2),
              onTap: () {
                _checkCanSend(() {
                  controller.textInputFocusNode.requestFocus();
                  controller.showTextSend.value = true;
                });
              },
              child: TextView(
                text: "聊骚快人一步，请勇于发言",
                color: COLOR.color_999999,
                fontSize: 14.w,
              ),
            ),
            8.w.horizontalSpace,
            ImageView(
              src: AppImagePath.chat_send_picture,
              width: 36.w,
              height: 36.w,
            ).onOpaqueTap(() {
              _checkCanSend(() {
                controller.sendPictureMesage();
              });
            }),
            8.w.horizontalSpace,
            ImageView(
              src: AppImagePath.chat_send_red_envelopes,
              width: 36.w,
              height: 36.w,
            ).onOpaqueTap(() {
              _checkCanSend(() {
                SendRedEnvelopesDialog((String num, String goldNum) {
                  controller.sendRedEnvelopes(num, goldNum);
                }).show();
              });
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomCommentView() {
    return ValueListenableBuilder(
      valueListenable: controller.showTextSend,
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Visibility(
              visible: value,
              maintainState: true,
              child: _buildInputView(),
            ),
            Visibility(
              visible: !value,
              maintainState: true,
              child: _buildMessageSendView(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomNotJoinView() {
    return EasyButton(
      "加入群聊，开始聊骚",
      backgroundColor: Colors.white.withValues(
        alpha: 0.1,
      ),
      width: 334.w,
      height: 42.w,
      borderRadius: BorderRadius.circular(42.w / 2),
      textStyle: TextStyle(color: COLOR.color_00a2f9, fontSize: 14.w),
      onTap: () {
        controller.networkForUserJoin();
      },
    );
  }

  _buildTimeHeaderView(String title) {
    return TextView(
      text: title,
      textAlign: TextAlign.center,
      fontSize: 12.w,
      color: Colors.white.withValues(alpha: 0.6),
    ).paddingOnly(top: 10.w, bottom: 5.w);
  }

  _buildMessageListView() {
    return Obx(() => EasyRefresh(
          onRefresh: () {
            controller.loadMoreMessageList();
          },
          child: CustomScrollView(
            controller: controller.scrollController,
            slivers: [
              SliverMainAxisGroup(
                  slivers: controller.messages.entries
                      .where((messages) => messages.value.isNotEmpty)
                      .map((messages) {
                return SliverMainAxisGroup(
                  slivers: [
                    SliverPersistentHeader(
                      pinned: false,
                      delegate: _StickyHeaderDelegate(
                        height: 40,
                        child: _buildTimeHeaderView(messages.key),
                      ),
                    ),
                    SliverList.separated(
                      itemCount: messages.value.length,
                      itemBuilder: (context, index) {
                        if (messages.value[index].msgType == 4) {
                          return RedEnvelopesTipView(
                            message: messages.value[index],
                          );
                        }
                        return MessageView(
                          message: messages.value[index],
                          receiveRedAction: () async {
                            if (messages.value[index].msgId == null) {
                              return;
                            }
                            final quote =
                                await controller.networkForReceiveRedEnvelope(
                                    messages.value[index].msgId!);
                            if (quote == null) {
                              return;
                            }
                            ReceiveRedEnvelopesDialog(
                                message: messages.value[index],
                                receiveAction: () {
                                  controller.networkForReceiveRedEnvelope(
                                      messages.value[index].msgId!);
                                }).show();
                          },
                          sendingFailAction: () {
                            controller.sendFailedMesage(messages.value[index]);
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return 10.w.verticalSpace;
                      },
                    )
                  ],
                );
              }).toList()),
              Container(height: 20).sliverBox,
            ],
          ).paddingHorizontal(14.w),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        title: TextView(text: controller.roomName),
        backgroundColor: COLOR.color_161824,
        actions: [
          Obx(
            () => EasyButton(
              controller.isOwner.value ? "解散" : "退出",
              textStyle: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              onTap: () {
                _buildDisbandDialog();
              },
            ),
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size(0, 0),
          child: Divider(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Obx(
              () => controller.announcement.value?.status == true
                  ? _buildTopMessage()
                  : const SizedBox.shrink(),
            ),
            Expanded(child: _buildMessageListView()),
            Obx(() => controller.isJoin.value
                ? _buildBottomCommentView()
                : _buildBottomNotJoinView()),
          ],
        ),
      ),
    );
  }
}

// 自定义悬浮标题代理
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  _StickyHeaderDelegate({required this.height, required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(height: height, child: child);
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return oldDelegate.child != child || oldDelegate.height != height;
  }
}
