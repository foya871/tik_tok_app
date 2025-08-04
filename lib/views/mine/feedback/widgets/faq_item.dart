import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../utils/color.dart';
import '../feedback_logic.dart';

class FaqsItem extends StatefulWidget {
  final int index;
  final FAQItem item;

  const FaqsItem({
    super.key,
    required this.index,
    required this.item,
  });

  @override
  State<FaqsItem> createState() => _FaqsItemState();
}

class _FaqsItemState extends State<FaqsItem>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.item.question,
            style: TextStyle(
                fontSize: 14.sp,
                color: COLOR.color_f50b4c,
                fontWeight: FontWeight.w500),
            softWrap: true,
          ),
          6.h.verticalSpace,
          Text(
            widget.item.answer,
            style: TextStyle(
              fontSize: 14.sp,
              color: COLOR.white_80,
            ),
            softWrap: true,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}
