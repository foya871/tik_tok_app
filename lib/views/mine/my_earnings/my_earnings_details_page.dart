import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/mine/earings_detaills_model.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/mine/my_earnings/my_earnings_details_page_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../utils/color.dart';

class MyEarningsDetailsPage extends GetView<MyEarningsDetailsPageController> {
  const MyEarningsDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBar(title: const Text('收益详情')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () {
        controller.getHttpDat(isRefresh: true);
      },
      onLoad: () {
        controller.getHttpDat(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<EaringsDetaillsModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return _buildItemView(value);
          },
        ),
        separatorBuilder: (BuildContext context, int index) => 10.verticalSpace,
      ),
    );
  }

  _buildItemView(EaringsDetaillsModel model) {
    return AppBgView(
      radius: 6.w,
      backgroundColor: COLOR.color_222222,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.w),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: "${model.nickName}",
                color: COLOR.white,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              5.verticalSpace,
              TextView(
                text: Utils.dateFmt(model.createdAt ?? ""),
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
            ],
          ),
          const Spacer(),
          TextView(
            text: "+${model.amount ?? 0}",
            color: COLOR.white,
            fontSize: 20.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
