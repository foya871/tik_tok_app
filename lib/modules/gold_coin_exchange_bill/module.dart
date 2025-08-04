import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/gold_coin_exchanged_cell_model/gold_coin_exchanged_cell_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class GoldCoinExchangeBillModule
    extends GetView<GoldCoinExchangeBillController> {
  const GoldCoinExchangeBillModule({super.key});

  Widget _buildItemView(GoldCoinExchangedCellModel item) {
    return Container(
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
              AppImagePath.pay_balance,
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
                  item.desc ?? '',
                  style: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "订单编号:${item.cardId}",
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
                  "-${item.price?.toString() ?? ''}金币",
                  style: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Text.rich(
                //   style: TextStyle(
                //     fontSize: 16.w,
                //     fontWeight: FontWeight.w500,
                //     color: Colors.white,
                //   ),
                //   TextSpan(
                //     children: [
                //       TextSpan(text: item.mark == 1 ? '+' : '-'),
                //       TextSpan(text: "${item.amount}"),
                //       TextSpan(
                //           text: item.currencyType == 1
                //               ? '元'
                //               : item.currencyType == 2
                //                   ? '金币 '
                //                   : '元'),
                //     ],
                //   ),
                // ),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
        controller: controller.refreshController,
        onRefresh: () {
          controller.pagingController.refresh();
        },
        // onLoad: () => controller.geRechargeRecordList(isRefresh: false),
        child: PagedListView.separated(
          pagingController: controller.pagingController,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          builderDelegate:
              PagedChildBuilderDelegate<GoldCoinExchangedCellModel>(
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
            height: 10.w,
            color: Colors.transparent,
            thickness: 1,
          ).paddingHorizontal(12.w),
        ));
  }
}
