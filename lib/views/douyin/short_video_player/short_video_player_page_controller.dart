import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../model/query_model.dart';

import '../../../http/api/api.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../model/play/cdn_model.dart';
import '../../../model/video_base_model.dart';
import '../../../services/storage_service.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/consts.dart';
import '../../../utils/enum.dart';
import '../../../utils/init_ad_vertisement_info.dart';
import '../../../utils/logger.dart';
import '../../../utils/utils.dart';
import 'common/short_v_p_cell_controller.dart';
import 'common/short_video_model.dart';

enum ShortVideoPlayerMode {
  local,
  remote,
}

const _pageSize = 60;
const _invisibleItemsThreshold = 5; // 提前加载下一页的数量
const _preLoadDetailCount = 1; // 详情预加载数量

typedef ShortVideoOrAdModel = dynamic; // VideoBaseModel | AdvertisementInfos
const adPlace = AdPlaceNameEnum.PLAY_WIDGET;

class ShortVideoPlayerPageController extends GetxController {
  late final ShortVideoPlayerMode mode;
  late final int? loadType;

  ShortVideoPlayerPageController();
  late final int _adInterval;
  int _lastSliceCount = 0;
  bool _inited = false;
  late QueryModel queryModel;
  StreamSubscription? queryEventSubs;

  AdvertisementInfos? getNextAd() => initWeightAdvertisementInfo(adPlace);

  final pagingController = PagingController<int, ShortVideoOrAdModel>(
    firstPageKey: Consts.pageFirst,
    invisibleItemsThreshold: _invisibleItemsThreshold,
  );
  late final PageController pageController;
  var cdnLines = <CdnRsp>[];
  int currentIndex = -1;
  bool pageVisible = false;
  final cellControllers = <int, ShortVPCellController>{};

  StorageService get storageService => Get.find<StorageService>();

  double get initSpeed => storageService.shortSettingPlaySpeed;

  void onPlayerCompleted() {
    if (isClosed) return;
    if (storageService.shortSettingAutoNext) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOut,
      );
    }
  }

  void preLoadDetail(int index) {
    final itemList = pagingController.itemList;
    if (itemList == null || itemList.isEmpty) return;
    if (index < 0) return;
    final length = itemList.length;
    int preCount = 0;
    var nextIndex = index + 1;
    while (nextIndex < length) {
      final item = itemList[nextIndex++];
      if (item is ShortVideoModel) {
        item.fetchDetail(preCache: true);
        preCount++;
        if (preCount >= _preLoadDetailCount) {
          break;
        }
      }
    }
  }

  void onVisibleChange(bool pageVisible) {
    this.pageVisible = pageVisible;
    // 这里分为两种情况,
    // 1. 当本页面还在加载中就切走了，cell还未创建
    // 2. 当cell 已经加载完成了再切走
    // 所以 这里不直接使用 findCellController
    cellControllers[currentIndex]?.onPageVisibleChange(pageVisible);
  }

  void onPageIndexChanged(int index) {
    logger.d('onPageIndexChanged $index');
    deleteCellController(currentIndex);
    currentIndex = index;
    preLoadDetail(currentIndex);
    cellControllers[currentIndex]?.onPageIndexChange(currentIndex);
  }

  ShortVPCellController findCellController(int index, ShortVideoModel model) {
    return cellControllers.putIfAbsent(
      index,
      () => Get.find<ShortVPCellController>()
        ..init(
          model,
          pageController: this,
        ),
    );
  }

  void deleteCellController(int index) {
    final c = cellControllers[index];
    if (c == null) return;
    Get.asap(() {
      c.onDelete();
      Get.log('"ShortVPCellController index:$index" onClose() called');
      Get.log('"ShortVPCellController index:$index" deleted from memory');
      cellControllers.remove(index);
    });
  }

  void _initAdInterval() {
    _adInterval = AdUtils.interval(adPlace);
  }

  List<ShortVideoOrAdModel> _insertAd(List<VideoBaseModel> videos,
      {required int startIndex}) {
    final items = <ShortVideoOrAdModel>[];
    for (final e in videos) {
      items.add(ShortVideoModel(e, index: startIndex++));
      if (_adInterval > 0) {
        _lastSliceCount++;
        if (_lastSliceCount == _adInterval) {
          final ad = getNextAd();
          if (ad != null) {
            startIndex++;
            items.add(ad);
          }
          _lastSliceCount = 0;
        }
      }
    }
    return items;
  }

  void _fetchLocalVideos(int page,
      {required List<ShortVideoOrAdModel> models}) {
    pagingController.appendLastPage(models);
    if (page == Consts.pageFirst) {
      preLoadDetail(0);
    }
    if (models.isNotEmpty) {
      onPageIndexChanged(0);
    }
  }

  Future<void> _fetchRemoteVideos(int page) async {
    assert(loadType != null, 'short bad load type');
    List<VideoBaseModel>? resp = await Api.getVideoList(
      page: page,
      pageSize: _pageSize,
      loadType: loadType!,
      queryModel: queryModel,
    );

    // if (resp == null) {
    //   pagingController.error = 'error';
    //   return;
    // }
    List<ShortVideoOrAdModel> items =
        _insertAd(resp, startIndex: pagingController.itemList?.length ?? 0);

    if (resp.length < _pageSize) {
      pagingController.appendLastPage(items);
    } else {
      pagingController.appendPage(items, page + 1);
    }
    if (page == Consts.pageFirst) {
      if (items.isNotEmpty) {
        currentIndex = 0;
      }
      preLoadDetail(0);
    }
  }

  void _initInner() {
    _initAdInterval();

    pagingController.addStatusListener((status) {
      if (status == PagingStatus.loadingFirstPage) {
        currentIndex = -1;
        _deleteAllCellController();
      }
    });

    if (mode == ShortVideoPlayerMode.local) {
      final localVideos =
          Utils.asType<List<VideoBaseModel>>(Get.arguments?['videos'])!;
      final initVideoId = Utils.asType<int>(Get.arguments?['initVideoId']);

      final models = _insertAd(localVideos, startIndex: 0);
      if (localVideos.isEmpty) {
        pageController = PageController();
      } else {
        var initialPage = 0;
        if (initVideoId != null) {
          var initIndex = models.indexWhere(
            (e) => e is ShortVideoModel && e.base.videoId == initVideoId,
          );
          if (initIndex >= 0) initialPage = initIndex;
        }

        pageController = PageController(initialPage: initialPage);
      }

      pagingController.addPageRequestListener(
        (page) => _fetchLocalVideos(page, models: models),
      );
    } else {
      pageController = PageController();
      pagingController.addPageRequestListener(_fetchRemoteVideos);
    }
  }

  void _handleQueryEvent(QueryEvent e) {
    queryModel = e.query;
    pagingController.refresh();
  }

  void init(ShortVideoPlayerMode mode, {int? loadType}) {
    if (_inited) return;
    _inited = true;
    this.mode = mode;
    this.loadType = loadType;
    queryEventSubs = EventBusInst.listen<QueryEvent>(
      _handleQueryEvent,
      test: (e) => !queryModel.isEqual(e.query),
    );
    _initInner();
  }

  @override
  void onInit() {
    queryModel = Get.find<StorageService>().queryModel;
    // GetWidget 延迟初始
    super.onInit();
  }

  void _deleteAllCellController() {
    cellControllers.forEach((k, _) => deleteCellController(k));
  }

  @override
  void onClose() {
    _deleteAllCellController();
    queryEventSubs?.cancel();
    pageController.dispose();
    pagingController.dispose();

    super.onClose();
  }
}
