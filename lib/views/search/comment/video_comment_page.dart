import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/keep_alive_wrapper.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/comment/comment_dynamic_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/comment/comment_cell.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';

import '../../../http/service/api_service.dart';
import '../../../model/comment/comment_model.dart';
import '../widgets/video_result_page_controller.dart';
import 'comment_video_cell.dart';

class VideoCommentPage extends StatefulWidget {
  const VideoCommentPage({
    super.key,
    required this.videoId,
  });

  final int videoId;

  @override
  State createState() => _CommentPageState();
}

class _CommentPageState extends State<VideoCommentPage> {
  final _pageSize = 40;
  final PagingController<int, CommentModel> _pagingController =
      PagingController(firstPageKey: 1);
  final VideoResultPageController controller =
      Get.find<VideoResultPageController>();

  var parentId = 0;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _pagingController.dispose();
  }

  Future _initListData(int pageKey) async {
    final result = await httpInstance.get(
      url: "video/commentList",
      queryMap: {
        "page": pageKey,
        "pageSize": _pageSize,
        "videoId": widget.videoId,
      },
      complete: CommentModel.fromJson,
    );

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result ?? []);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result ?? [], nextPageKey as int?);
    }
  }

  _buildInput() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.only(left: 14.w, right: 14.w, bottom: 9.w),
          color: COLOR.transparent,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 332.w,
                  height: 38.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.color_EEEEEE,
                      borderRadius: BorderRadius.circular(19.w)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '写下你的评论…',
                        style: TextStyle(
                          color: COLOR.color_666666,
                          fontSize: 14.w,
                        ),
                      ).marginOnly(left: 10.w),
                      Image.asset(
                        AppImagePath.community_comment_send,
                        width: 26.w,
                        height: 26.w,
                        fit: BoxFit.fill,
                      ).marginOnly(right: 10.w),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 280.w,
                      height: 38.w,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          color: COLOR.color_EEEEEE,
                          borderRadius: BorderRadius.circular(19.w)),
                      child: ValueListenableBuilder(
                          valueListenable: controller.defaultText,
                          builder: (context, value, child) {
                            return TextField(
                              focusNode: controller.focusNode,
                              maxLines: 1,
                              style: TextStyle(
                                color: COLOR.color_333333,
                                fontSize: 14.w,
                              ),
                              controller: controller.commTextController,
                              onSubmitted: (value) {
                                // controller.handleComment(widget.videoId);
                              },
                              decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.only(bottom: 11.w, left: 15.w),
                                  hintText: value,
                                  hintStyle: TextStyle(
                                    color: COLOR.color_666666,
                                    fontSize: 14.w,
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0))),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0)))),
                            );
                          }),
                    ),
                    Image.asset(
                      AppImagePath.community_comment_send,
                      width: 26.w,
                      height: 26.w,
                      fit: BoxFit.fill,
                    ).onOpaqueTap(() {
                      // controller.handleComment(widget.videoId);
                    }).marginOnly(left: 10.w),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.all(15.w),
              child: SizedBox(width: 15.w),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  '全部评论',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15.w),
              child: Image.asset(
                AppImagePath.community_dialog_close,
                width: 18.w,
                height: 18.w,
              ),
            ).onOpaqueTap(() {
              Navigator.pop(context);
            }),
          ],
        ),
        Expanded(
          child: KeepAliveWrapper(
            child: RefreshIndicator(
              onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
              child: PagedListView<int, CommentModel>(
                padding: EdgeInsets.only(top: 0.w),
                addAutomaticKeepAlives: true,
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<CommentModel>(
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    return CommentVideoCell(model: item);
                  },
                ),
              ),
            ),
          ),
        ),
        _buildInput(),
      ],
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
