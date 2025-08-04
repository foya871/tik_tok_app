import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/keep_alive_wrapper.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/topic/topic_cell.dart';

class TopicMorePage extends StatefulWidget {
  const TopicMorePage({super.key});

  @override
  State createState() => _TopicMorePageState();
}

class _TopicMorePageState extends State<TopicMorePage> {
  final _pageSize = 40;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入你要找的话题');

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    commTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  Future _initListData(int pageKey) async {
    List<CommunityTopicModel>? result = await Api.getTopic(
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        centerTitle: true,
        title: Text(
          '更多话题',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 17.w,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          Divider(
            color: COLOR.color_19ffffff,
            thickness: 1.w,
            height: 0.w,
          ),
          Container(
            width: double.infinity,
            height: 32.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
                color: COLOR.white_10,
                borderRadius: BorderRadius.circular(5.w)),
            child: ValueListenableBuilder(
                valueListenable: defaultText,
                builder: (context, value, child) {
                  return TextField(
                    focusNode: focusNode,
                    maxLines: 1,
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 13.w,
                    ),
                    controller: commTextController,
                    onSubmitted: (value) {},
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.only(bottom: 13.w, left: 15.w),
                        hintText: value,
                        hintStyle: TextStyle(
                          color: COLOR.white_60,
                          fontSize: 13.w,
                        ),
                        enabledBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                        focusedBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
                  );
                }),
          ).marginOnly(left: 14.w, top: 10.w, right: 14.w, bottom: 10.w),
          Expanded(
            child: KeepAliveWrapper(
              child: RefreshIndicator(
                onRefresh: () => Future.sync(
                  () => _pagingController.refresh(),
                ),
                child: PagedListView<int, CommunityTopicModel>(
                  padding: EdgeInsets.only(top: 0.w),
                  addAutomaticKeepAlives: true,
                  pagingController: _pagingController,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityTopicModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) {
                      return TopicCell(model: item);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      focusNode.unfocus();
    });
  }
}
