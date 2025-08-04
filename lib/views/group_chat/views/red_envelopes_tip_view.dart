import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/chat/group_chat_message_model.dart';
import 'package:tik_tok_app/utils/color.dart';

class RedEnvelopesTipView extends StatelessWidget {
  const RedEnvelopesTipView({
    super.key,
    required this.message,
  });

  final GroupChatMessageModel message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(4.w),
        ),
        padding: EdgeInsets.only(
          left: 8.w,
          right: 15.w,
          top: 4.w,
          bottom: 4.w,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImageView(
              src: AppImagePath.chat_message_red_envelope,
              width: 14.2.w,
              height: 16.w,
            ),
            4.8.horizontalSpace,
            TextView(
              text:
                  "${message.isMe ? "你" : message.sendNickName}领取了${message.sendNickName}${message.redEnvelopeType == 1 ? "金币" : "会员"}",
              color: Colors.white,
              fontSize: 11.w,
              fontWeight: FontWeight.w500,
            ),
            TextView(
              text: "红包",
              color: COLOR.color_f50d4b,
              fontSize: 11.w,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
