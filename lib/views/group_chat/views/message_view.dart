import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/chat/group_chat_message_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/group_chat/views/picture_message_view.dart';
import 'package:tik_tok_app/views/group_chat/views/red_envelopes_mesage_view.dart';
import 'package:tik_tok_app/views/group_chat/views/text_mesage_view.dart';

class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.message,
    required this.receiveRedAction,
    required this.sendingFailAction,
  });
  final GroupChatMessageModel message;
  final VoidCallback receiveRedAction;
  final VoidCallback sendingFailAction;

  Widget _buildUserTypeView() {
    var path = "";
    if (message.officialUser == true) {
      path = AppImagePath.chat_group_user_official;
    } else if (message.groupLeader == true) {
      path = AppImagePath.chat_group_user_owner;
    } else if (message.administrators == true) {
      path = AppImagePath.chat_group_user_admin;
    }
    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    return ImageView(
      src: path,
      height: 16.w,
    );
  }

  Widget _buildContentView() {
    //消息类型 1-文字，2-图片，3-红包，4-领取
    switch (message.msgType) {
      case 2:
        return PictureMessageView(
            url: message.imgs?.first ?? "",
            time: message.formatedTime,
            isMe: message.isMe);
      case 3:
        return RedEnvelopesMesageView(
          expiredTime: DateTime.parse(message.redEnvelopeEndAt ?? ""),
          receiveRed: receiveRedAction,
        );
      default:
        return TextMesasgeView(
            text: message.content ?? "",
            time: message.formatedTime,
            isMe: message.isMe);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userChilren = [
      TextView(
        text: message.sendNickName ?? "",
        color: Colors.white.withValues(alpha: 0.6),
        fontSize: 12.w,
      ),
      4.horizontalSpace,
      _buildUserTypeView()
    ];

    final contentChilren = [
      _buildContentView(),
      8.w.horizontalSpace,
      ImageView(
        src: AppImagePath.chat_message_send_fail,
        width: 26.w,
        height: 26.w,
      ).onOpaqueTap(() {
        sendingFailAction();
      })
    ];

    final children = [
      ImageView(
        src: message.sendLogo ?? "",
        width: 50.w,
        height: 50.w,
        borderRadius: BorderRadius.circular(50.w / 2),
      ),
      10.horizontalSpace,
      Column(
        crossAxisAlignment:
            message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          8.verticalSpace,
          Row(
            children:
                message.isMe ? userChilren.reversed.toList() : userChilren,
          ),
          4.verticalSpace,
          message.sendingStatus == MessageSendingStatus.failed
              ? Row(
                  children: message.isMe
                      ? contentChilren.reversed.toList()
                      : contentChilren,
                )
              : _buildContentView(),
        ],
      ),
    ];

    return Row(
      mainAxisAlignment:
          message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: message.isMe ? children.reversed.toList() : children,
    );
  }
}
