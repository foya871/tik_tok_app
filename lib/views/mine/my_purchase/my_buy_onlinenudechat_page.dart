import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/model/meet/meet_user_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/meet/views/meet_user_item_view.dart';

import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import 'my_buy_meetuser_page_controller.dart';

class MyOnlineNudeChatPage extends GetView<MyBuyMeetUserPageController> {
  const MyOnlineNudeChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedGridView(
        pagingController: controller.pagingController,
        padding: EdgeInsets.all(14.w),
        builderDelegate: PagedChildBuilderDelegate<MeetUserListModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return MeetUserItemView(user: value).onOpaqueTap(() {
                Get.toNakedChatDetail(meetUserId: value.meetUserId ?? 0);
              });
            }),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8.w,
          crossAxisSpacing: 6.w,
          childAspectRatio: 163 / 199,
        ),
      ),
    );
  }
}
