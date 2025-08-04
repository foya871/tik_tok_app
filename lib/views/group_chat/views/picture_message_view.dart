import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';

class PictureMessageView extends StatelessWidget {
  const PictureMessageView({
    super.key,
    required this.url,
    required this.time,
    required this.isMe,
  });

  final String url;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ImageView(
          src: url,
          borderRadius: _getBorderRadius(),
          width: 214.w,
        ),
        Positioned(
            right: 14.w,
            bottom: 7.w,
            child: AppBgView(
              height: 19.w,
              backgroundColor: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(19.w / 2),
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: TextView(
                  text: time,
                  color: Colors.white,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w500),
            ))
      ],
    );
  }

  BorderRadius _getBorderRadius() {
    return isMe
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(4),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          );
  }
}
