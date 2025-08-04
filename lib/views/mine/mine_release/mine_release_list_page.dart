import 'package:tik_tok_app/components/customize_alert.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/model/commodity/commodity_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/no_more/no_data_masonry_grid_view.dart';
import '../../../components/text_view.dart';
import 'mine_modify_product_page.dart';
import 'mine_release_list_page_controller.dart';

class MineReleaseListPage extends GetView<MineReleaseListPageController> {
  final String classifyId;
  final String classifyTitle;
  const MineReleaseListPage(
      {super.key, required this.classifyId, required this.classifyTitle});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MineReleaseListPageController>(tag: classifyId);
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      body: BaseRefreshSimpleWidget(
        controller,
        child: Obx(() => _buildBody(controller)),
      ),
    );
  }

  _buildBody(_) {
    final data = _.data;
    final dataInited = _.dataInited;
    return NoDataMasonryGridView.count(
      crossAxisCount: 1,
      itemCount: data.length,
      itemBuilder: (ctx, i) {
        CommodityModel item = data[i];
        return Container(
          width: 333.w,
          height: 207.w,
          decoration: BoxDecoration(
            color: COLOR.color_222222,
            borderRadius: BorderRadius.circular(4.w),
          ),
          child: Column(
            children: [
              Container(
                width: 333.w,
                height: 155.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(4.w),
                    topRight: Radius.circular(4.w),
                  ),
                ),
                child: Row(
                  children: [
                    ImageView(
                      src: item.images?[0] ?? "",
                      width: 106.w,
                      height: 136.w,
                      borderRadius: BorderRadius.all(Radius.circular(4.w)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: item.commodityDesc ?? "",
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                              color: COLOR.white,
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 6.w),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 2.w),
                              decoration: BoxDecoration(
                                border: Border.all(color: COLOR.color_ff004e),
                                borderRadius: BorderRadius.circular(4.w),
                              ),
                              child: TextView(
                                text: "已售${item.saleNum ?? 0}件",
                                fontSize: 12.w,
                                fontWeight: FontWeight.w400,
                                color: COLOR.color_ff004e,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            TextView(
                              text: "价格：",
                              fontSize: 15.w,
                              fontWeight: FontWeight.w500,
                              color: COLOR.color_999999,
                            ),
                            TextView(
                              text: item.price.toString(),
                              fontSize: 15.w,
                              fontWeight: FontWeight.w500,
                              color: COLOR.white,
                            ),
                          ],
                        )
                      ],
                    ).paddingOnly(
                        left: 10.w, right: 10.w, top: 10.w, bottom: 10.w),
                  ],
                ),
              ),
              Container(
                width: 333.w,
                height: 52.w,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: COLOR.white.withValues(alpha: 0.1),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 72.w,
                      height: 32.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: COLOR.color_333333,
                        borderRadius: BorderRadius.circular(4.w),
                        border: Border.all(color: COLOR.color_999999),
                      ),
                      child: TextView(
                        text: "删除",
                        fontSize: 14.w,
                        color: COLOR.color_999999,
                      ),
                    ).onOpaqueTap(() {
                      customizeAlert(Get.context!,
                          topTitle: '温馨提示',
                          title: '确定要删除该条商品信息',
                          submit: '确定', okAction: () async {
                        _.deleteCommodity(item.commodityId ?? 0);
                      });
                    }),
                    Container(
                      width: 72.w,
                      height: 32.w,
                      margin: EdgeInsets.only(left: 14.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: COLOR.color_ff004e,
                        borderRadius: BorderRadius.circular(4.w),
                      ),
                      child: TextView(
                        text: "修改",
                        fontSize: 14.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ).onOpaqueTap(() {
                      Get.to(() => const MineModifyProductPage(), arguments: {
                        'commodityId': item.commodityId,
                        'commodity': item,
                        'classifyTitle': classifyTitle,
                      });
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      noData: dataInited,
      crossAxisSpacing: 0.w,
      mainAxisSpacing: 10.w,
      emptyWidget: const NoData.empty().marginTop(88.w),
    ).marginOnly(left: 14.w, right: 14.w, top: 10.w);
  }
}
