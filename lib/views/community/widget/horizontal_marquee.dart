import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marquee/marquee.dart';
import 'package:tik_tok_app/model/announcement/announcement.dart';
import 'package:tik_tok_app/utils/color.dart';

class HorizontalMarquee extends StatelessWidget {
  const HorizontalMarquee({
    super.key,
    required this.model,
    this.onTap,
  });

  final AnnouncementModel model;
  final void Function(AnnouncementModel)? onTap; // 点击回调

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30.h,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          if (onTap != null) {
            onTap!(model);
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          alignment: Alignment.centerLeft,
          child: _buildContent(model.content ?? ''),
        ),
      ),
    );
  }

  Widget _buildContent(String text) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: text,
            style: TextStyle(
              fontSize: 12.sp,
              color: COLOR.color_f50d4b,
            ),
          ),
          maxLines: 1,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: double.infinity);

        final textWidth = textPainter.width;
        final containerWidth = constraints.maxWidth;

        if (textWidth <= containerWidth) {
          // 短内容，不滚动
          return Text(
            text,
            style: TextStyle(
              fontSize: 12.sp,
              color: COLOR.color_f50d4b,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
        } else {
          // 长内容，滚动
          return Marquee(
            text: text,
            style: TextStyle(
              fontSize: 12.sp,
              color: COLOR.color_f50d4b,
            ),
            scrollAxis: Axis.horizontal,
            blankSpace: 50.w,
            velocity: 30.0,
            pauseAfterRound: const Duration(seconds: 1),
            startPadding: 10.w,
            accelerationDuration: const Duration(seconds: 1),
            accelerationCurve: Curves.linear,
            decelerationDuration: const Duration(milliseconds: 500),
            decelerationCurve: Curves.easeOut,
          );
        }
      },
    );
  }
}
