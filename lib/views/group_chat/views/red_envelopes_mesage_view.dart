import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/group_chat/red_envelopes_countdown_controller.dart';

class RedEnvelopesMesageView extends StatelessWidget {
  const RedEnvelopesMesageView({
    super.key,
    required this.expiredTime,
    required this.receiveRed,
  });

  final DateTime expiredTime; // 添加过期时间参数
  final VoidCallback receiveRed;

  Widget _buildCountdownText(Duration remaining) {
    if (remaining.isNegative) {
      return TextView(
        text: "红包倒计时已结束",
        color: Colors.white,
        fontSize: 11.w,
      );
    }

    final days = remaining.inDays;
    final hours = remaining.inHours.remainder(24);
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    var time = "";

    if (days > 0) {
      time = "$days天${_pad(hours)}时${_pad(minutes)}分${_pad(seconds)}秒";
    } else if (hours > 0) {
      time = "${_pad(hours)}时${_pad(minutes)}分${_pad(seconds)}秒";
    } else if (minutes > 0) {
      time = "${_pad(minutes)}分${_pad(seconds)}秒";
    } else {
      time = "${_pad(seconds)}秒";
    }

    return TextView(
      text: "红包倒计时：$time",
      color: Colors.white.withValues(alpha: 0.8),
      fontSize: 11.w,
    );
  }

  @override
  Widget build(BuildContext context) {
    final timerController = Get.find<RedEnvelopesCountdownController>();

    return Obx(() {
      final remaining = expiredTime.difference(timerController.currentTime);

      return AppBgView(
        backgroundColor: COLOR.color_FA9D3B,
        borderRadius: BorderRadius.circular(4.w),
        width: 180.w,
        height: 78.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            Row(
              children: [
                15.horizontalSpace,
                ImageView(
                    src: AppImagePath.chat_message_red_envelope,
                    width: 30.w,
                    height: 34.w),
                14.horizontalSpace,
                TextView(
                  text: "金币红包",
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                )
              ],
            ),
            10.verticalSpace,
            Divider(
              height: 1.w,
              color: Colors.white.withValues(alpha: 0.2),
            ).paddingHorizontal(5.w),
            2.verticalSpace,
            _buildCountdownText(remaining).paddingLeft(15.w),
          ],
        ),
        onTap: () {
          receiveRed();
        },
      );
    });
  }

  String _pad(int number) => number.toString().padLeft(2, '0');
}
