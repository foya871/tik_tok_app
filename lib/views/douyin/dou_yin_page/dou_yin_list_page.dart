import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/ad_banner/insert_ad.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../http/api/api.dart';
import '../../../model/query_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../services/storage_service.dart';
import '../../../services/user_service.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/enum.dart';

class DouYinListPage extends StatefulWidget {
  final int loadType;
  final String? cityName;

  const DouYinListPage.city(this.cityName, {super.key})
      : loadType = VideoListLoadTypeEnum.city;
  const DouYinListPage.latest({super.key})
      : loadType = VideoListLoadTypeEnum.latest,
        cityName = null;
  const DouYinListPage.hottest({super.key})
      : loadType = VideoListLoadTypeEnum.hottest,
        cityName = null;

  @override
  State<DouYinListPage> createState() => _DouYinListPageState();
}

class _DouYinListPageState extends State<DouYinListPage> {
  final pageSize = 30;

  final adPlace = AdPlaceNameEnum.VIDEO_WIDGET;

  int adInterval = AdUtils.interval(AdPlaceNameEnum.VIDEO_WIDGET);

  /// 长视频分页控制器
  final PagingController<int, dynamic> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  StreamSubscription? subscription;
  StreamSubscription? citySubscription;

  late QueryModel _queryModel;
  String? cityName;
  final userService = Get.find<UserService>();

  void _handleQueryEvent(QueryEvent e) {
    _queryModel = e.query;
    pagingController.refresh();
  }

  bool queryEventChecker(QueryEvent e) {
    // if (e.query.isEqual(_queryModel)) {
    //   return false;
    // }
    return [VideoListLoadTypeEnum.hottest, VideoListLoadTypeEnum.latest]
        .contains(widget.loadType);
  }

  @override
  void initState() {
    super.initState();
    if (widget.loadType == VideoListLoadTypeEnum.city) {
      cityName = widget.cityName ?? userService.user.cityName;
      _queryModel = QueryModel();
    } else {
      _queryModel = Get.find<StorageService>().queryModel;
    }

    subscription = EventBusInst.listen<QueryEvent>(
      _handleQueryEvent,
      test: queryEventChecker,
    );
    citySubscription = EventBusInst.listen<UpdateCityEvent>(
      (e) {
        if (widget.loadType == VideoListLoadTypeEnum.city) {
          cityName = e.cityName;
          pagingController.refresh();
        }
      },
    );
    pagingController.addPageRequestListener((pageKey) {
      pagingControllerListener(pageKey);
    });
  }

  Future<void> pagingControllerListener(int pageKey) async {
    try {
      final data = await Api.getVideoList(
          page: pageKey,
          pageSize: pageSize,
          loadType: widget.loadType,
          cityName: cityName?.isEmpty == true ? null : cityName,
          queryModel: _queryModel);
      if (data.isNotEmpty) {
        List<dynamic> combined =
            _insertAds(data, pageKey, interval: adInterval);
        pagingController.appendPage(combined, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      pagingController.error = e;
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
        combined.add(InsertAdPlaceHolderModel(adPlace));
      }
    }
    return combined;
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      onRefresh: () async {
        pagingController.refresh();
      },
      child: PagedMasonryGridView<int, dynamic>(
        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: pagingController,
        // physics: const ClampingScrollPhysics(),
        builderDelegate: PagedChildBuilderDelegate<dynamic>(
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          itemBuilder: (context, item, index) {
            if (item is VideoBaseModel) {
              if (item.videoMark == 1) {
                return VideoBaseOrAdCell.small(item);
              } else {
                return VideoBaseOrAdCell.bigVertical(
                  item,
                  onTapVideo: () {
                    final items = pagingController.itemList
                        ?.whereType<VideoBaseModel>()
                        .toList();

                    Get.toShortVideoPlay(
                      items ?? [],
                      initVideoId: item.videoId,
                    );
                  },
                );
              }
            } else if (item is InsertAdPlaceHolderModel) {
              return InsertAd.fromPlaceholder(
                item,
                width: VideoBaseCell.smallWidth,
                height: VideoBaseCell.bigVerticalImageHeight,
                hasTitle: true,
              );
            }
            return const SizedBox.shrink();
          },
        ),
        gridDelegateBuilder: (int childCount) {
          return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2);
        },
      ),
    );
  }

  @override
  void dispose() {
    subscription?.cancel();
    citySubscription?.cancel();
    super.dispose();
  }
}
