import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/circle_image.dart';
import 'package:tik_tok_app/utils/utils.dart';

class CommentCellHeader extends StatelessWidget {
  const CommentCellHeader(
      {super.key,
      required this.logo,
      required this.nickName,
      required this.time,
      required this.officialComment,
      required this.createdAt});

  final String logo;
  final String nickName;
  final String time;
  final bool officialComment;
  final String createdAt;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          CircleImage.network(
            logo,
            size: 35.w,
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nickName,
                  style: TextStyle(
                      color: officialComment
                          ? const Color(0xffff3c4d)
                          : const Color(0xff8e8e93),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  Utils.dateAgo(createdAt),
                  style: TextStyle(
                      color: const Color(0xffb7b7b7), fontSize: 11.sp),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
