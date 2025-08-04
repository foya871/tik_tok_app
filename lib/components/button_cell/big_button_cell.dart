import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/color.dart';

class BigButtonCell extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const BigButtonCell({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 332.w,
      height: 40.w,
      //
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: COLOR.hexColor("#ff004e"),
          borderRadius: BorderRadius.circular(6.w)),
      child: TextView(
          text: text,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
          color: COLOR.white),
    ).onOpaqueTap(() {
      onTap?.call();
    });
  }
}
