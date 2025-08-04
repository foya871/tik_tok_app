import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

class TagsView extends StatefulWidget {
  final int? defaultIndex; // 当前选中的索引

  final String? label;
  final List<String> options;
  final ValueChanged<int?>? onSelected;

  const TagsView({
    super.key,
    this.label,
    required this.options,
    this.onSelected,
    this.defaultIndex,
  });

  @override
  _TagsViewState createState() => _TagsViewState();
}

class _TagsViewState extends State<TagsView> {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.defaultIndex;
  }

  void _onItemTap(int? index) {
    setState(() {
      selectedIndex = index;
    });

    widget.onSelected?.call(index);
  }

  _buildTagsView() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.options.length,
      itemBuilder: (context, index) {
        bool isSelected = selectedIndex == index;
        return GestureDetector(
          onTap: () => _onItemTap(index),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            margin: EdgeInsets.only(right: 10.w),
            decoration: BoxDecoration(
              color: isSelected
                  ? COLOR.color_f50d4b
                  : Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4.w),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.options[index],
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.label == null) {
      return _buildTagsView();
    } else {
      return Row(
        children: [
          if (widget.label != null)
            AppBgView(
              backgroundColor:
                  selectedIndex == null ? COLOR.color_ff004e : null,
              width: 50.w,
              height: 32.w,
              radius: 4.w,
              child: Text(
                widget.label!,
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ).onTap(() {
                _onItemTap(null);
              }),
            ).paddingRight(12.w),
          // 右侧可滑动的选项
          Expanded(child: _buildTagsView()),
        ],
      );
    }
  }
}
