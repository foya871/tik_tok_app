import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/utils/color.dart';

class AppBarView extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final String? titleText;
  final double? titleSpacing;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final double? elevation;
  final bool? primary;
  final bool? isShowBottomLine;

  const AppBarView({
    super.key,
    this.title,
    this.titleText,
    this.titleSpacing,
    this.actions,
    this.elevation,
    this.bottom,
    this.primary,
    this.isShowBottomLine,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: COLOR.color_161824,
      title: title ??
          Text(
            titleText ?? '',
            overflow: TextOverflow.ellipsis,
            style: kTextStyle(
              COLOR.white,
              fontsize: 17.w,
              weight: FontWeight.w500,
            ),
          ),
      titleSpacing: titleSpacing,
      actions: actions,
      bottom: isShowBottomLine == true
          ? PreferredSize(
              preferredSize: preferredSize,
              child: Divider(
                color: COLOR.white_10,
                thickness: 1.h,
              ),
            )
          : bottom,
      elevation: elevation ?? 0,
      primary: primary ?? true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
