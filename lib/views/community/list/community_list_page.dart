import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/ad_banner/text_ad.dart';
import 'package:tik_tok_app/components/keep_alive_wrapper.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:tik_tok_app/views/community/community_page_controller.dart';
import 'package:tik_tok_app/views/community/list/community_cell.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.loadType,
    this.topicId,
  });

  final int dataType;
  final int? loadType;
  final String? topicId;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);
  final intervalNum =
      initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  List<AdvertisementInfos> ads =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.DYNAMIC_INSERT);
  final intervalNum2 = initRuleIntervalNum(AdPlaceNameEnum.DYNAMIC_INSERT);

  StreamSubscription? subscription;
  final controller = Get.find<CommunityPageController>();

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
    subscription = EventBusInst.listen<FollowEvent>((event) {
      _pagingController.itemList?.forEach((e) {
        if (e.userId == event.toUserId) {
          e.isAttention = event.isAttention;
        }
      });
      setState(() {});
    });

    // 监听刷新状态
    ever(controller.refreshList, (bool value) {
      if (value &&
          controller.currentDataType.value == widget.dataType &&
          controller.currentLoadType.value == widget.loadType) {
        _pagingController.refresh();
        controller.refreshList.value = false;
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    subscription?.cancel();
    _pagingController.dispose();
  }

  Future _initListData(int pageKey) async {
    List<CommunityModel>? result = [];
    if (widget.dataType == 1 ||
        widget.dataType == 2 ||
        widget.dataType == 3 ||
        widget.dataType == 4) {
      result = await Api.getDynamicList(
        loadType: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 5 ||
        widget.dataType == 6 ||
        widget.dataType == 7 ||
        widget.dataType == 8) {
      result = await Api.getTopicDynamicList(
        loadType: widget.loadType ?? 0,
        topicId: widget.topicId ?? '',
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: PagedListView<int, CommunityModel>(
        padding: EdgeInsets.only(top: 0.w),
        addAutomaticKeepAlives: true,
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          newPageErrorIndicatorBuilder: (context) => const NoData(),
          firstPageErrorIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            if ((widget.dataType == 1 ||
                    widget.dataType == 2 ||
                    widget.dataType == 3 ||
                    widget.dataType == 4) &&
                index > 0 &&
                intervalNum > 0 &&
                (index + 1) % intervalNum == 0 &&
                ads.isNotEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommunityCell(model: item),
                  const TextAd(
                    adress: AdPlaceNameEnum.COMMUNITY_WORD_INSERT,
                  ).marginOnly(left: 14.w, right: 14.w),
                  Divider(
                    color: COLOR.color_11121d,
                    thickness: 6.w,
                    height: 0.w,
                  ).marginOnly(top: 15.w, bottom: 10.w),
                ],
              );
            }
            if ((widget.dataType == 1 ||
                    widget.dataType == 2 ||
                    widget.dataType == 3 ||
                    widget.dataType == 4) &&
                index > 0 &&
                intervalNum2 > 0 &&
                (index + 1) % intervalNum2 == 0 &&
                ad != null &&
                ad?.adId != null) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommunityCell(model: item),
                  InsertAd(
                    adress: AdPlaceNameEnum.DYNAMIC_INSERT,
                    height: 100.w,
                  ).marginOnly(left: 14.w, right: 14.w, bottom: 10.w),
                  Divider(
                    color: COLOR.color_11121d,
                    thickness: 6.w,
                    height: 0.w,
                  ).marginOnly(top: 15.w, bottom: 10.w),
                ],
              );
            }
            return CommunityCell(model: item);
          },
        ),
      ),
    );
  }
}
