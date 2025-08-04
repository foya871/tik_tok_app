import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../model/mine/system_notice_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import 'message_notice_page_controller.dart';

class MessageNoticePage extends GetView<MessageNoticePageController> {
  const MessageNoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "系统通知",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
          child: BaseRefreshWidget(
            controller,
            child: PagedListView<int, SystemNoticeModel>(
              addAutomaticKeepAlives: true,
              pagingController: controller.pagingController,
              padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 14.w),
              builderDelegate: PagedChildBuilderDelegate<SystemNoticeModel>(
                firstPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                newPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
                itemBuilder: (context, item, index) => _itemView(item),
              ),
            ),
          ),
        ),
      ],
    );
  }

  _itemView(SystemNoticeModel model) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.w),
      child: Column(
        children: [
          Center(
            child: TextView(
                text: Utils.dateFmt(
                    model.createdAt ?? "", ["yyyy", '-', 'mm', '-', 'dd']),
                fontSize: 11.w,
                color: COLOR.white),
          ),
          SizedBox(height: 10.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.w),
              color: COLOR.white_10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                    text: model.title ?? "",
                    fontSize: 13.w,
                    color: COLOR.white),
                TextView(
                    text: model.content ?? "",
                    fontSize: 12.w,
                    color: COLOR.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
