import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/rech_cell_model/rech_cell_model.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class VipBillModule extends GetView<VipBillController> {
  const VipBillModule({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: controller.refreshController,
      onRefresh: () {
        controller.pagingController.refresh();
      },
      // onLoad: () {
      //   controller.pagingController.loadNextPage();
      // },
      child: PagedListView.separated(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
        ),
        builderDelegate: PagedChildBuilderDelegate<RechCellModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) => Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              spacing: 10.w,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18.w),
                  ),
                  child: Image.asset(
                    switch (item.payType) {
                      0 => AppImagePath.pay_balance,
                      1 => AppImagePath.pay_wx,
                      2 => AppImagePath.pay_zfb,
                      _ => AppImagePath.pay_balance,
                    },
                    width: 36.w,
                    height: 36.w,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title ?? '',
                        style: TextStyle(
                          fontSize: 16.w,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "订单编号:${item.tradeNo}",
                        style: TextStyle(
                          fontSize: 11.w,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "+${item.money?.toString() ?? ''}元",
                        style: TextStyle(
                          fontSize: 16.w,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        Utils.dateFmt(item.createdAt?.toString() ?? ''),
                        style: TextStyle(
                          fontSize: 11.w,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        separatorBuilder: (context, index) => Divider(
          height: 10.w,
          color: Colors.transparent,
          thickness: 1,
        ),
      ),
    );
  }
}
