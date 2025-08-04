import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/comics_cell/widget.dart';
import 'package:tik_tok_app/components/fiction_cell/widget.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';
import 'package:tik_tok_app/model/fiction_cell_model/fiction_cell_model.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../search_result/search_result_page_controller.dart';

class FictionResult extends StatefulWidget {
  const FictionResult({super.key, required this.keyWord});

  final String keyWord;

  @override
  State<FictionResult> createState() => _FictionResultState();
}

class _FictionResultState extends State<FictionResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 20;

  final searchType = 5; // 小说

  var loadType = 1; //  1-最新 2-最热

  final adPlace = AdPlaceNameEnum.PORTRAY_LIST;

  final EasyRefreshController refreshController = EasyRefreshController();

  /// 小说分页控制器
  final PagingController<int, FictionCellModel?> pagingController =
      PagingController(firstPageKey: 1);

  int adInterval = AdUtils.interval(AdPlaceNameEnum.PORTRAY_LIST);

  void handleSearch(int pageKey) async {
    try {
      final result = await httpInstance
          .get<Map<String, dynamic>>(url: "search/keyWord", queryMap: {
        "searchWord": widget.keyWord,
        "page": pageKey,
        "pageSize": pageSize,
        "searchType": searchType,
        "loadType": loadType,
      });

      List<dynamic> dynamicList = result["fictionListRes"] ?? [];

      List<FictionCellModel> fictionListRes =
          dynamicList.map((e) => FictionCellModel.fromJson(e)).toList();

      if (fictionListRes.isEmpty || fictionListRes.length < pageSize) {
        pagingController.appendLastPage(fictionListRes);
        return;
      }

      final combined = _insertAds(
        fictionListRes,
        pageKey,
        interval: adInterval,
      );

      pagingController.appendPage(combined, pageKey + 1);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  List<FictionCellModel?> _insertAds<T>(
      List<FictionCellModel?> items, int pageKey,
      {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<FictionCellModel?> combined = [];
    int offset = pageKey * pageSize; // 假设每页固定数量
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
    pagingController.addPageRequestListener((pageKey) {
      handleSearch(pageKey);
    });
  }

  Widget _buildLoadTypeWidget() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: loadType == 1 ? const Color(0xfff50d4b) : Colors.white10,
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
                color: loadType == 2 ? const Color(0xfff50d4b) : Colors.white10,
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLoadTypeWidget(),
        Expanded(
            child: EasyRefresh(
                controller: refreshController,
                onRefresh: () {
                  pagingController.refresh();
                },
                child: PagedMasonryGridView<int, FictionCellModel?>(
                  padding: EdgeInsets.only(
                      left: 14.w, right: 14.w, top: 10.w, bottom: 100.w),
                  pagingController: pagingController,
                  gridDelegateBuilder: (context) =>
                      const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  mainAxisSpacing: 10.w,
                  crossAxisSpacing: 10.w,
                  showNewPageProgressIndicatorAsGridChild: false,
                  showNewPageErrorIndicatorAsGridChild: false,
                  showNoMoreItemsIndicatorAsGridChild: false,
                  builderDelegate: PagedChildBuilderDelegate<FictionCellModel?>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => Container(
                      alignment: Alignment.topCenter,
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppImagePath.shi_pin_no_data,
                            width: 140.w,
                            height: 153.w,
                          ),
                          12.w.verticalSpace,
                          Text(
                            '无相关搜索结果',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ).marginOnly(top: 12.w),
                        ],
                      ),
                    ),
                    itemBuilder: (context, item, index) => item != null
                        ? FictionCellWidget(
                            fictionId: item.fictionId ?? 0,
                            fictionTitle: item.fictionTitle ?? "",
                            coverImg: item.coverImg ?? "",
                            chapterId: item.chapterNewNum ?? 0)
                        : InsertAd(
                            adress: adPlace,
                            width: 109.w,
                            height: 144.h,
                            markInPicRightBottom: true,
                            hasTitle: true,
                          ),
                  ),
                )))
      ],
    );
  }
}
