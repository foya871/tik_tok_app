import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/community/community_model.dart';
import '../../../../utils/color.dart';
import '../../../community/list/community_cell.dart';
import 'user_list_dynamic_controller.dart';

class UserListDynamicPage extends StatelessWidget {
  const UserListDynamicPage({super.key, required this.userId});
  final int userId;

  @override
  Widget build(BuildContext context) {
    final UserListDynamicController logic =
        Get.put(UserListDynamicController(userId: userId), tag: '$userId');

    return Scaffold(
      backgroundColor: COLOR.color_161824,
      body: _buildPageview(logic),
    );
  }

  _buildPageview(UserListDynamicController logic) {
    return RefreshIndicator(
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 12.w),
          pagingController: logic.pagingController,
          addAutomaticKeepAlives: true,
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, item, index) {
              return CommunityCell(model: item);
            },
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
          ),
        ),
        onRefresh: () async {
          logic.pagingController.refresh();
        });
  }
}
