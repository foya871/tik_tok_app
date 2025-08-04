import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/ad_banner/insert_ad.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/picture_cell/picture_cell.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../model/picture_cell_model/picture_cell_model.dart';
import '../../../repositories/picture.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../search_result/search_result_page_controller.dart';

class PictureResult extends StatefulWidget {
  final String keyWord;

  const PictureResult({super.key, required this.keyWord});

  @override
  State<PictureResult> createState() => _PictureResultState();
}

class _PictureResultState extends State<PictureResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 20;

  final searchType = 4; // 写真

  var loadType = 1; //  1-最新 2-最热

  final adPlace = AdPlaceNameEnum.PORTRAY_LIST;

  int adInterval = AdUtils.interval(AdPlaceNameEnum.PORTRAY_LIST);

  /// 长视频分页控制器
  final PagingController<int, dynamic> _pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  Future<void> longVideoPagingControllerListener(int pageKey) async {
    try {
      debugPrint("longVideoPagingControllerListener: $pageKey");
      debugPrint("widget.keyWord: ${widget.keyWord}");

      final result = await PictureRepositoryImpl().fetchPictureList(
          page: pageKey,
          title: widget.keyWord,
          sortType: loadType,
          pageSize: pageSize);
      // List<dynamic> videoList = result["bloggerList"] ?? [];
      List<PictureCellModel> data = result;
      if (pageKey == 1) {
        _pagingController.itemList?.clear();
      }
      if (data.isNotEmpty && data.length == pageSize) {
        List<dynamic> combined =
            _insertAds(data, pageKey, interval: adInterval);
        _pagingController.appendPage(combined, pageKey + 1);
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
    int offset = pageKey * pageSize; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(AdvertisementInfos());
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
  void didUpdateWidget(PictureResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keyWord != widget.keyWord) {
      _pagingController.refresh();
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
          onRefresh: () async {
            await longVideoPagingControllerListener(1);
          },
          child: PagedGridView<int, dynamic>(
            padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 14.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<dynamic>(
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
                        color: COLOR.white,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 12.w),
                  ],
                ),
              ),
              itemBuilder: (context, item, index) {
                if (item is AdvertisementInfos) {
                  return InsertAd(
                    adress: adPlace,
                    width: 109.w,
                    height: 144.h,
                    markInPicRightBottom: true,
                    hasTitle: true,
                  );
                }
                return PictureCell(picture: item);
              },
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 3.w,
                mainAxisSpacing: 12.w,
                crossAxisCount: 3,
                childAspectRatio: 109 / 168),
          ),
        ))
      ],
    );
  }

  Widget buildPictureCell(PictureCellModel model) {
    return Column(
      children: <Widget>[
        Stack(
          children: [
            Positioned.fill(
              child: ImageView(
                src: model.coverImg ?? '',
                width: 109.w,
                height: 144.h,
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            Positioned(
                bottom: 4.h,
                right: 4.h,
                child: (model.picType ?? 0) == -1
                    ? Container(
                        width: 26.w,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        height: 16,
                        alignment: Alignment.center,
                        child: Text(
                          "广告",
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                        ),
                      )
                    : Container(
                        height: 16.h,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Text(
                          "${model.imgNum}张",
                          style:
                              TextStyle(fontSize: 11.sp, color: Colors.white),
                        ),
                      ))
          ],
        ),
        Container(
          margin: EdgeInsets.only(top: 6.h),
          child: Text(
            model.title ?? "",
            style: TextStyle(
              color: COLOR.white,
              fontSize: 13.w,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ).onOpaqueTap(() {
      // TODO
      // Get.toUserPage(userId: model.userId ?? 0);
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
                _pagingController.refresh();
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
                _pagingController.refresh();
              });
            }
          }),
        ],
      ),
    );
  }
}
