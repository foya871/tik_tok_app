import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/model/comics_detail_model/chapter_list.dart';
import 'package:tik_tok_app/utils/extension.dart';

class ComicsChapterListBottomSheetWidget extends StatefulWidget {
  const ComicsChapterListBottomSheetWidget({
    super.key,
    required this.isEnd,
    required this.chapterNewNum,
    required this.chapterList,
    required this.lastReadChapterId,
    required this.comicsId,
  });

  final bool isEnd;
  final int chapterNewNum;
  final List<ChapterList> chapterList;
  final int lastReadChapterId;
  final int comicsId;
  // final Future<void> Function() onClose;

  @override
  State<ComicsChapterListBottomSheetWidget> createState() =>
      _ComicsChapterListBottomSheetState();
}

class _ComicsChapterListBottomSheetState
    extends State<ComicsChapterListBottomSheetWidget> {
  bool isReverse = false;

  List<ChapterList> get reverseChapterList =>
      widget.chapterList.reversed.toList();

  void updateIsReverse() {
    setState(() {
      isReverse = !isReverse;
    });
  }

  Widget _handleBottomSheetBuilderHeader() {
    return SizedBox(
      width: 360.w,
      height: 57.w,
      child: Stack(
        children: [
          Center(
            child: Text(
              '选集',
              style: TextStyle(
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xffffffff)),
            ),
          ),
          Positioned(
              right: 18.w,
              top: 20.w,
              child: Icon(
                Icons.close,
                size: 20.w,
                color: const Color(0xffffffff),
              ).onTap(() {
                Get.back();
              }))
        ],
      ),
    );
  }

  // Widget _buildChangeChapterListSortTextAction(bool toReverse) {
  //   return GestureDetector(
  //       onTap: () {
  //         updateIsReverse();
  //       },
  //       child: Text(toReverse ? '倒序' : '正序',
  //           style: TextStyle(
  //               color: isReverse == toReverse
  //                   ? const Color(0xffDD001B)
  //                   : const Color(0xff333333),
  //               fontSize: 12.w)));
  // }

  // Widget _handleBottomSheetBuilderSortAction() {
  //   return Container(
  //     height: 29.w,
  //     margin: EdgeInsets.only(bottom: 12.w),
  //     padding: EdgeInsets.symmetric(horizontal: 14.w),
  //     color: const Color(0xfff1f1f1),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text(
  //           widget.isEnd == true
  //               ? '已完结/共${widget.chapterNewNum}话'
  //               : '连载中/更新至${widget.chapterNewNum}话',
  //           style: TextStyle(color: const Color(0xff333333), fontSize: 12.w),
  //         ),

  //         Row(
  //           children: [
  //             _buildChangeChapterListSortTextAction(false),
  //             Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: 11.w),
  //                 child: const Text('|')),
  //             _buildChangeChapterListSortTextAction(true),
  //           ],
  //         )
  //         // })
  //       ],
  //     ),
  //   );
  // }

  Widget _handleBottomSheetBuilderChapterList() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 100.w),
      child: Wrap(
          spacing: 10.w,
          runSpacing: 10.w,
          children: widget.chapterList
              .map((chapter) => GestureDetector(
                    onTap: () {
                      Get.back(result: chapter.chapterId);
                    },
                    child: Container(
                        width: 45.w,
                        height: 36.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: chapter.chapterId == widget.lastReadChapterId
                              ? const Color(0xffDD001B)
                              : const Color(0xffffffff).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.all(Radius.circular(6.w)),
                        ),
                        child: Text(
                          chapter.chapterNum.toString(),
                          style: TextStyle(
                              color:
                                  chapter.chapterId == widget.lastReadChapterId
                                      ? const Color(0xffffffff)
                                      : const Color(0xff999999),
                              fontSize: 12.w,
                              fontWeight: FontWeight.w500),
                        )),
                  ))
              .toList()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: 360.w,
          child: Stack(
            children: [
              Flex(
                direction: Axis.vertical,
                children: [
                  _handleBottomSheetBuilderHeader(),
                  Expanded(child: _handleBottomSheetBuilderChapterList())
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
