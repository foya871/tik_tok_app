import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/ad_cells/ad_base_cell.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/ad_banner/insert_ad.dart';
import '../../../components/no_more/no_more.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/service/api_service.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../model/search/chit_chat_list_model.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/init_ad_vertisement_info.dart';
import '../search_result/search_result_page_controller.dart';

class ChitChatResult extends StatefulWidget {
  final String keyWord;

  const ChitChatResult({super.key, required this.keyWord});

  @override
  State<ChitChatResult> createState() => _ChitChatResultState();
}

class _ChitChatResultState extends State<ChitChatResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 10;

  final searchType = 3;

  var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.DYNAMIC_INSERT);
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.DYNAMIC_INSERT);

  /// 分页控制器
  final PagingController<int, dynamic> _pagingController =
      PagingController(firstPageKey: 1);

  /// 刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  Future<void> longVideoPagingControllerListener(int pageKey) async {
    try {
      debugPrint("longVideoPagingControllerListener: $pageKey");
      debugPrint("widget.keyWord: ${widget.keyWord}");

      final result = await httpInstance.get<ChitChatListModel>(
        url: 'chatRoom/list',
        queryMap: {
          'type': 1,
          'page': pageKey,
          'roomName': widget.keyWord,
          'pageSize': pageSize,
        },
      );
      List<dynamic> videoList = result["data"] ?? [];
      List<ChitChatListModel> data =
          videoList.map((e) => ChitChatListModel.fromJson(e)).toList();
      if (pageKey == 1) {
        _pagingController.itemList?.clear();
      }
      if (data.isNotEmpty && data.length == pageSize) {
        _pagingController.appendPage(data, pageKey + 1);
      } else {
        _pagingController.appendLastPage(data);
      }
    } catch (e) {
      _pagingController.error = e;
    }
  }

  List<dynamic> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<dynamic> combined = [];
    int offset = pageKey * 10; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(null);
      }
    }
    return combined;
  }

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      longVideoPagingControllerListener(pageKey);
    });
  }

  @override
  void didUpdateWidget(ChitChatResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keyWord != widget.keyWord) {
      _pagingController.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      onRefresh: () async {
        await longVideoPagingControllerListener(1);
      },
      child: PagedListView<int, dynamic>(
        padding: EdgeInsets.only(top: 7.w),
        addAutomaticKeepAlives: true,
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<dynamic>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            if (index > 0 &&
                intervalNum > 0 &&
                (index + 1) % intervalNum == 0 &&
                ad != null &&
                ad?.adId != null) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildCommodityCell(item, index),
                  InsertAd(
                    adress: AdPlaceNameEnum.DYNAMIC_INSERT,
                    height: 100.w,
                    markInPicRightBottom: true,
                  ).marginSymmetric(horizontal: 14.w, vertical: 4.h),
                ],
              );
            }
            return buildCommodityCell(item, index);
          },
        ),
      ),
    );
  }

  Widget buildCommodityCell(ChitChatListModel model, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(5.w),
      ),
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4),
      width: Get.width,
      height: 80.h,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          ImageView(
            src: model.roomLogo ?? '',
            width: 119.w,
            height: 68.h,
            borderRadius: BorderRadius.circular(5.r),
          ).marginAll(6.w),
          3.horizontalSpace,
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      model.roomName ?? '',
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColor.white,
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    2.h.verticalSpace,
                    Text(
                      "已加入 ${model.roomTotalNum ?? 0}/${model.maximumNum}",
                      style: TextStyle(fontSize: 12.sp, color: Colors.white60),
                    ),
                    2.h.verticalSpace,
                    Text(model.newMessage ?? "",
                        style:
                            TextStyle(fontSize: 12.sp, color: COLOR.white_80),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                ).marginOnly(top: 6.w, bottom: 6.w, right: 20.w)),
                Positioned(
                    right: 0,
                    top: 0,
                    child: Visibility(
                      visible: model.official ?? false,
                      child: const Center(
                        child: Image(
                          image: AssetImage(AppImagePath.search_icon_official),
                          height: 28,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    ))
              ],
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      if (model.roomId == null || model.userId == null) {
        return;
      }
      Get.toGroupChat(
          roomId: model.roomId!,
          roomName: model.roomName ?? "",
          groupOwnerId: model.userId!);
    });
  }

  Widget buildADSItemCell(AdvertisementInfos adBean) {
    return SizedBox(
      height: 100.h,
      width: Get.width - 28.w,
      child: AdBaseCell.banner(adBean),
    ).marginSymmetric(horizontal: 14.w);
  }
}
