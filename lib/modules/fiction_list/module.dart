import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/fiction_cell/widget.dart';
import 'package:tik_tok_app/model/fiction_cell_model/fiction_cell_model.dart';

import 'controller.dart';

class FictionListModule extends GetView<FictionListController> {
  const FictionListModule({super.key});

  Widget _buildFilterItemWidget(String text, {bool isSelected = false}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: 13.w,
          color: isSelected
              ? const Color(0xfff50d4b)
              : Colors.white.withValues(alpha: 0.5)),
    );
  }

  Widget _buildFilter(String filterTypeName, List<Widget> filterItems) {
    return Row(
      spacing: 29.w,
      children: [
        _buildFilterItemWidget(filterTypeName),
        Expanded(
            child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(right: 14.w),
          child: Row(
            spacing: 29.w,
            children: filterItems,
          ),
        ))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 14.w, top: 10.w),
              child: Column(
                spacing: 10.w,
                children: [
                  _buildFilter(
                      "分类",
                      controller.classifyList
                          .map((e) => GestureDetector(
                                onTap: () {
                                  controller.updateClassId(e.$1);
                                },
                                child: Obx(() => _buildFilterItemWidget(e.$2,
                                    isSelected:
                                        controller.classId.value == e.$1)),
                              ))
                          .toList()),
                  _buildFilter(
                      "篇幅",
                      controller.spaceList
                          .map((e) => GestureDetector(
                                onTap: () {
                                  controller.updateFictionSpace(e.$1);
                                },
                                child: Obx(() => _buildFilterItemWidget(e.$2,
                                    isSelected:
                                        controller.fictionSpace.value == e.$1)),
                              ))
                          .toList()),
                ],
              ),
            ),
          ),
        ];
      },
      body: EasyRefresh(
        controller: controller.easyRefreshController,
        onRefresh: () async {
          controller.pagingController.refresh();
        },
        child: PagedMasonryGridView<int, FictionCellModel>(
          padding: EdgeInsets.only(
              left: 14.w, right: 14.w, top: 10.w, bottom: 100.w),
          pagingController: controller.pagingController,
          gridDelegateBuilder: (context) =>
              const SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 10.w,
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          builderDelegate: PagedChildBuilderDelegate<FictionCellModel>(
            itemBuilder: (context, item, index) => FictionCellWidget(
                fictionId: item.fictionId ?? 0,
                fictionTitle: item.fictionTitle ?? "",
                coverImg: item.coverImg ?? "",
                chapterId: item.chapterNewNum ?? 0),
          ),
        ),
      ),
    );
  }
}
