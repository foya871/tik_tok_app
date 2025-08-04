import 'package:tik_tok_app/model/tran_cell_model/tran_cell_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import 'recharge_record_page_controller.dart';

class RechargeRecordPage extends GetView<RechargeRecordPageController> {
  const RechargeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar:
          AppBar(backgroundColor: COLOR.color_161616, title: const Text('记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
        controller: controller.refreshController,
        onRefresh: () => controller.geRechargeRecordList(isRefresh: true),
        onLoad: () => controller.geRechargeRecordList(isRefresh: false),
        child: PagedListView.separated(
          pagingController: controller.pagingControllers,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          builderDelegate: PagedChildBuilderDelegate<TranCellModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return _buildItemView(item);
            },
          ),
          separatorBuilder: (context, index) => Divider(
            height: 1.w,
            color: COLOR.color_222222,
            thickness: 1,
          ).paddingHorizontal(12.w),
        ));
  }

  _buildItemView(TranCellModel item) {
    return AppBgView(
      width: double.infinity,
      backgroundColor: COLOR.color_161616,
      padding: EdgeInsets.symmetric(vertical: 15.w, horizontal: 12.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.title ?? "sdsdsd",
                color: COLOR.white,
                fontSize: 14.w,
              ),
              8.verticalSpace,
              TextView(
                text: Utils.dateFmt(item.createdAt?.toString() ?? "",
                    ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':', 'nn']),
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
            ],
          ),
          const Spacer(),
          TextView(
            text: "${item.amount ?? 0}元",
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
