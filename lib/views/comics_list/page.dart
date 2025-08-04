import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/comics_cell/widget.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';
import 'package:tik_tok_app/views/comics_list/controller.dart';

class ComicsListPage extends GetView<ComicsListController> {
  const ComicsListPage({super.key});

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
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: const Text("漫画"),
            ),
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxScrolled) {
                return [
                  // SliverAppBar(title: const Text("漫画"),)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(left: 14.w),
                      child: Column(
                        spacing: 10.w,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => _buildFilter(
                              "分类",
                              controller.comicsTypeList
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          controller.updateComicsType(e.$1);
                                        },
                                        child: _buildFilterItemWidget(e.$2,
                                            isSelected:
                                                controller.comicsType.value ==
                                                    e.$1),
                                      ))
                                  .toList())),

                          Obx(() => _buildFilter(
                              "标签",
                              controller.tagList
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          controller.updateTagId(e.tagId);
                                        },
                                        child: _buildFilterItemWidget(
                                            e.title ?? "",
                                            isSelected:
                                                controller.tagId.value ==
                                                    e.tagId),
                                      ))
                                  .toList())),

                          Obx(() => _buildFilter(
                              "类型",
                              controller.classifyList
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          controller.updateClassId(e.classId);
                                        },
                                        child: _buildFilterItemWidget(
                                            e.title ?? "",
                                            isSelected:
                                                controller.classId.value ==
                                                    e.classId),
                                      ))
                                  .toList())),

                          Obx(() => _buildFilter(
                              "进度",
                              controller.isEndList
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          controller.updateIsEnd(e.$1);
                                        },
                                        child: _buildFilterItemWidget(e.$2,
                                            isSelected:
                                                e.$1 == controller.isEnd.value),
                                      ))
                                  .toList())),

                          Obx(() => _buildFilter(
                              "排序",
                              controller.orderTypeList
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          controller.updateOrderType(e.$1);
                                        },
                                        child: _buildFilterItemWidget(e.$2,
                                            isSelected: e.$1 ==
                                                controller.orderType.value),
                                      ))
                                  .toList())),
                          // Row(
                          //   spacing: 29.w,
                          //   children: [
                          //     _buildFilterItemWidget("排序"),
                          //     ...controller.orderTypeList.map((e) =>
                          //         _buildFilterItemWidget(e.$2,
                          //             isSelected:
                          //                 controller.orderType.value == e.$1)),
                          //   ],
                          // )
                        ],
                      ),
                    ),
                  )
                ];
              },
              body: EasyRefresh(
                onRefresh: () async {
                  controller.pagingController.refresh();
                },
                // onLoadMore: () async {
                //   controller.pagingController.loadNextPage();
                // },
                child: PagedMasonryGridView<int, ComicsCellModel>(
                  padding: EdgeInsets.only(
                      left: 14.w, right: 14.w, top: 10.w, bottom: 100.w),
                  pagingController: controller.pagingController,
                  gridDelegateBuilder: (context) =>
                      const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  mainAxisSpacing: 10.w,
                  crossAxisSpacing: 10.w,
                  builderDelegate: PagedChildBuilderDelegate<ComicsCellModel>(
                    itemBuilder: (context, item, index) => ComicsCellWidget(
                        comicsId: item.comicsId ?? 0,
                        comicsTitle: item.comicsTitle ?? "",
                        isEnd: item.isEnd ?? false,
                        coverImg: item.coverImg ?? "",
                        isWatched: item.watched ?? false),
                  ),
                ),
              ),
            )));
  }
}
