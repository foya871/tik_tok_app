import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

class SearchEntryCell extends StatelessWidget {
  const SearchEntryCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.w,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xff212326),
        borderRadius: BorderRadius.circular(16.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        children: [
          Image.asset(
            AppImagePath.icons_search,
            width: 16.w,
            height: 16.w,
          ),
          10.horizontalSpace,
          Text(
            '输入你想要搜索的关键字',
            style: TextStyle(color: const Color(0xff959595), fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
