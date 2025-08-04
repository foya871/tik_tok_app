import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/list/community_cell.dart';

import '../../../components/ad_banner/insert_ad.dart';
import '../../../components/ad_banner/text_ad.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/init_ad_vertisement_info.dart';
import '../search_result/search_result_page_controller.dart';

class DynamicResult extends StatefulWidget {
  final String keyWord;

  const DynamicResult({
    super.key,
    required this.keyWord,
  });

  @override
  State<DynamicResult> createState() => _DynamicResultState();
}

class _DynamicResultState extends State<DynamicResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 10;

  final searchType = 2; // 帖子

  var loadType = 1; //  1-最新 2-最热

  // final adPlace = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  final intervalNum =
      initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  final intervalNum1 = initRuleIntervalNum(AdPlaceNameEnum.DYNAMIC_INSERT);
  List<AdvertisementInfos> ads =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.DYNAMIC_INSERT);

  /// 长视频分页控制器
  final PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      longVideoPagingControllerListener(pageKey);
    });
  }

  @override
  void didUpdateWidget(DynamicResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keyWord != widget.keyWord) {
      pagingController.refresh();
    }
  }

  Future<void> longVideoPagingControllerListener(int pageKey) async {
    try {
      debugPrint("longVideoPagingControllerListener: $pageKey");
      debugPrint("widget.keyWord: ${widget.keyWord}");

      final result = await httpInstance.get(
        url: controller.searchApiUrl,
        queryMap: {
          'loadType': loadType,
          'searchWord': widget.keyWord,
          'searchType': searchType,
          'page': pageKey,
          'pageSize': pageSize
        },
      );
      List<dynamic> dynamicList = result["dynamicList"] ?? [];
      List<CommunityModel> data =
          dynamicList.map((e) => CommunityModel.fromJson(e)).toList();

      if (data.isNotEmpty && data.length == pageSize) {
        //TODO 添加广告
        pagingController.appendPage(data, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
    } catch (e) {
      pagingController.error = e;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLoadTypeWidget(),
        Expanded(
            child: EasyRefresh(
          controller: refreshController,
          onRefresh: () async => pagingController.refresh(),
          child: PagedListView<int, CommunityModel>(
            padding: const EdgeInsets.only(top: 10),
            addAutomaticKeepAlives: true,
            pagingController: pagingController,
            builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                if (index > 0 &&
                    intervalNum > 0 &&
                    (index + 1) % intervalNum == 0 &&
                    ads.isNotEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommunityCell(model: item),
                      const TextAd(
                        adress: AdPlaceNameEnum.COMMUNITY_WORD_INSERT,
                      ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w),
                    ],
                  );
                }
                if (index > 0 &&
                    intervalNum1 > 0 &&
                    (index + 1) % intervalNum1 == 0 &&
                    (ad != null && ad?.adId != null)) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommunityCell(
                        model: item,
                      ),
                      InsertAd(
                        adress: AdPlaceNameEnum.DYNAMIC_INSERT,
                        markInPicRightBottom: true,
                      ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w),
                    ],
                  );
                }
                return CommunityCell(
                  model: item,
                );
              },
            ),
          ),
        ))
      ],
    );
  }

  Widget _buildLoadTypeWidget() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: loadType == 1 ? COLOR.color_f50d4b : Colors.white10,
                borderRadius: BorderRadius.all(Radius.circular(2.r))),
            child: Text(
              "最新",
              style: TextStyle(fontSize: 13.sp, color: Colors.white),
            ),
          ).onOpaqueTap(() {
            if (loadType != 1) {
              setState(() {
                loadType = 1;
                pagingController.refresh();
              });
            }
          }),
          10.w.horizontalSpace,
          Container(
            width: 62.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: loadType == 2 ? COLOR.color_f50d4b : Colors.white10,
                borderRadius: BorderRadius.all(Radius.circular(2.r))),
            child: Text(
              "最热",
              style: TextStyle(fontSize: 13.sp, color: Colors.white),
            ),
          ).onOpaqueTap(() {
            if (loadType != 2) {
              setState(() {
                loadType = 2;
                pagingController.refresh();
              });
            }
          }),
        ],
      ),
    );
  }
}
