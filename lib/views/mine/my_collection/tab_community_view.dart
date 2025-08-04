import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/views/community/list/community_cell.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';

class TabCommunityView extends StatefulWidget {
  const TabCommunityView({super.key});

  @override
  State<TabCommunityView> createState() => _TabCommunityViewState();
}

class _TabCommunityViewState extends State<TabCommunityView> {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, CommunityModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  getMyCollectionPosts({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
    }
    Api.getMyCollectionPosts(
      page: pageIndex,
    ).then((response) {
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        }
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      refreshOnStart: true,
      onRefresh: () {
        getMyCollectionPosts(isRefresh: true);
      },
      onLoad: () {
        getMyCollectionPosts(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: pagingControllers,
        padding: EdgeInsets.symmetric(vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return CommunityCell(model: value);
          },
        ),
        separatorBuilder: (BuildContext context, int index) => 10.verticalSpace,
      ),
    );
  }
}
