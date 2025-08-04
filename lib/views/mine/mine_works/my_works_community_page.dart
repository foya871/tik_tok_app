import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/views/mine/mine_works/my_works_community_page_controller.dart';

import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/community/community_model.dart';
import '../../community/list/community_cell.dart';

class MyWorksCommunityPage extends GetView<MyWorksCommunityPageController> {
  const MyWorksCommunityPage({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, CommunityModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.only(top: 10.w, bottom: 15.w),
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return CommunityCell(model: value);
              })),
    );
  }
}
