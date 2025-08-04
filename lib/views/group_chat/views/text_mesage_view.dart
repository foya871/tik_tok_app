import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/utils/color.dart';

class TextMesasgeView extends StatelessWidget {
  const TextMesasgeView({
    super.key,
    required this.text,
    required this.time,
    required this.isMe,
  });

  final String text;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 214.w,
        minHeight: 36.w,
      ),
      decoration: BoxDecoration(
        color: isMe ? COLOR.color_00a2f9 : Colors.white.withValues(alpha: 0.2),
        borderRadius: _getBorderRadius(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildTextWithTime(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextWithTime() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(
          text: text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
        );

        final timeWidget = Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            time,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.w,
            ),
          ),
        );

        final textPainter = TextPainter(
          text: textSpan,
          textDirection: TextDirection.ltr,
          maxLines: 100,
        )..layout(maxWidth: constraints.maxWidth - _timeWidth(time));

        if (textPainter.didExceedMaxLines ||
            textPainter.width + _timeWidth(time) > constraints.maxWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(text,
                  style: const TextStyle(color: Colors.white, fontSize: 14)),
              timeWidget,
            ],
          );
        }

        return Wrap(
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500),
            ),
            timeWidget,
          ],
        );
      },
    );
  }

  double _timeWidth(String time) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: time,
        style: TextStyle(fontSize: 12.w),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.width + 8; // 8为左边距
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
