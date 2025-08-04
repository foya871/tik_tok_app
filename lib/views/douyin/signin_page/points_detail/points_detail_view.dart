import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/components/text_view.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/signin/points_detail_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import 'points_detail_controller.dart';

class PointsDetailPage extends StatelessWidget {
  PointsDetailPage({super.key});

  final PointsDetailController controller = Get.put(PointsDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const AppBarView(
          titleText: '记录',
        ),
        body: RefreshIndicator(
            child: PagedListView<int, PointsDetailModel>(
              padding: EdgeInsets.only(top: 12.w),
              pagingController: controller.pagingController,
              addAutomaticKeepAlives: true,
              builderDelegate: PagedChildBuilderDelegate(
                itemBuilder: (context, item, index) {
                  return _buildItem(item);
                },
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
              ),
            ),
            onRefresh: () async {
              controller.pagingController.refresh();
            }));
  }

  _buildItem(PointsDetailModel model) {
    int gifNum = model.giftList?.first.giftNum ?? 0;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      height: 64.w,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                  text: model.rewardName ?? '',
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                  color: COLOR.white),
              2.verticalSpace,
              TextView(
                  text: Utils.dateFmt(
                      model.rewardTime ?? "", ['yyyy', '.', 'mm', '.', 'dd']),
                  fontSize: 12.w,
                  fontWeight: FontWeight.w400,
                  color: COLOR.color_999999),
            ],
          )),
          TextView(
              text: gifNum > 0 ? '+$gifNum' : '$gifNum',
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
              color: COLOR.color_FACC00),
        ],
      ),
    );
  }
}
