/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-08 20:41:19
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-10 11:25:08
 * @FilePath: /tik_tok_app/lib/views/mine/sign_in/integral_record_list_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/mine/exchange_integral_record_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/logger.dart';
import 'package:tik_tok_app/views/mine/sign_in/sign_in_page_controller.dart';

class ExchangeIntegralRecordListPage extends GetView<SignInPageController> {
  const ExchangeIntegralRecordListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("兑换记录"),
      ),
      body: EasyRefresh(
          onRefresh: () {
            logger.i("refresh");
          },
          onLoad: () {
            logger.i("load");
          },
          child: EasyRefresh(
              controller: controller.refreshController,
              onRefresh: () => controller.getExchangeRecords(isRefresh: true),
              onLoad: () => controller.getExchangeRecords(isRefresh: false),
              child: PagedListView.separated(
                pagingController: controller.pagingControllers,
                padding: EdgeInsets.all(15.w),
                builderDelegate:
                    PagedChildBuilderDelegate<ExchangeIntegralRecordModel>(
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
                separatorBuilder: (context, index) => 10.verticalSpace,
              ))),
    );
  }

  _buildItemView(ExchangeIntegralRecordModel record) {
    return Container(
      height: 50.w,
      margin: EdgeInsets.only(bottom: 10.w),
      padding: EdgeInsets.only(left: 15.w, right: 15.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.w), color: COLOR.color_212326),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: record.desc ?? "",
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          TextView(
            text: "${record.integral ?? 0}",
            style: const TextStyle(color: COLOR.color_ff3c4d, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
