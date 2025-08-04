import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';

class SearchViewCommonHeader extends StatelessWidget {
  final TextEditingController editingController;
  final Function() onSearch;

  const SearchViewCommonHeader(
      {super.key, required this.editingController, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 32.w,
            backgroundColor: COLOR.color_2D2D2D,
            radius: 16.w,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Flex(
              direction: Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppImagePath.icons_search,
                  width: 16.w,
                  height: 16.w,
                ),
                8.horizontalSpace,
                Expanded(
                    child: TextField(
                  style: TextStyle(color: Colors.white, fontSize: 14.w),
                  controller: editingController,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    hintText: "输入你想要搜索的关键字",
                    hintStyle:
                        TextStyle(color: COLOR.color_898A8E, fontSize: 14.w),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ))
              ],
            ),
          ),
        ),
        10.horizontalSpace,
        AppBgView(
          text: '搜索',
          textSize: 15.sp,
          textColor: COLOR.color_D8201D,
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            onSearch.call();
          },
        ),
        14.horizontalSpace,
      ],
    );
  }
}
