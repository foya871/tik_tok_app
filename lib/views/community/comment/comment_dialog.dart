import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/views/community/comment/comment_page.dart';

class CommentDialog extends AbstractBottomSheet {
  CommentDialog(this.dynamicId) : super(isScrolledControlled: true);
  final int dynamicId;

  @override
  Widget build() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: Styles.borderRadius.top(10.w),
      ),
      constraints: BoxConstraints(maxHeight: 0.6.sh),
      child: CommentPage(
        dynamicId: dynamicId,
      ),
    );
  }
}
