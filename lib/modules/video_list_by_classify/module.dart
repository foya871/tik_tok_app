import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/general_video_cell/general_video_cell.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/short_widget/video_base_cell.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/model/video_classify_model/video_classify_model.dart';
import 'package:tik_tok_app/model/video_tag_cell_model/video_tag_cell_model.dart';
import 'package:tik_tok_app/modules/specials/module.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

class VideoListByClassifyModule extends StatefulWidget {
  const VideoListByClassifyModule({super.key, required this.classify});

  final VideoClassifyModel classify;

  @override
  State<VideoListByClassifyModule> createState() =>
      _VideoListByClassifyModuleState();
}

class _VideoListByClassifyModuleState extends State<VideoListByClassifyModule> {
  final List<VideoTagCellModel> tags = [];
  final List<String> sortTypes = ["最近更新", "本周最热", "最多观看", "十分钟以上"];
  final ScrollController _scrollController = ScrollController();
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.VIDEO_LIST_INSERT);

  List<T?> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<T?> combined = [];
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

  String sortType = "最近更新";
  String tagTitle = "";

  int getSortTypeIndex() {
    return sortTypes.indexOf(sortType);
  }

  final _pagingController =
      PagingController<int, VideoBaseModel?>(firstPageKey: 1);

  final _easyRefreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  void _changeSortType(String type) {
    setState(() {
      sortType = type == sortType ? "" : type;
      _pagingController.refresh();
    });
  }

  void _changeTagTitle(String title) {
    setState(() {
      tagTitle = title == tagTitle ? "" : title;
      _pagingController.refresh();
    });
  }

  Future<void> _initTags() async {
    try {
      final resp = await httpInstance.get(
          url: "video/classify/getTagsByClassify",
          queryMap: {
            "page": 1,
            "pageSize": 50,
            "classifyId": widget.classify.classifyId,
          },
          complete: VideoTagCellModel.fromJson);
      if (resp != null) {
        tags.addAll(resp);
        setState(() {});
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> pagingControllerListener(int pageKey) async {
    final Map<String, dynamic> queryMap = {
      "page": pageKey,
      "pageSize": 20,
      "classifyId": widget.classify.classifyId,
    };

    if (sortType.isNotEmpty) {
      queryMap["sortType"] = sortTypes.indexOf(sortType) + 1;
    }

    if (tagTitle.isNotEmpty) {
      queryMap["tagTitle"] = tagTitle;
    }
    try {
      final result = await httpInstance.get(
          url: "video/queryVideoByClassify",
          queryMap: queryMap,
          complete: VideoBaseModel.fromJson);

      final combined = _insertAds<VideoBaseModel?>(
        result,
        pageKey,
        interval: intervalNum,
      );

      if (combined.isNotEmpty) {
        _pagingController.appendPage(combined, pageKey + 1);
      } else {
        _pagingController.appendLastPage(combined);
      }
    } catch (e) {
      _pagingController.error = e;
    } finally {
      if (pageKey == 1) {
        _easyRefreshController.finishRefresh();
      } else {
        _easyRefreshController.finishLoad();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _initTags();
    _pagingController.addPageRequestListener((pageKey) {
      pagingControllerListener(pageKey);
    });
  }

  Widget _buildTags() {
    return GridView.count(
      crossAxisCount: 4,
      mainAxisSpacing: 7.w,
      crossAxisSpacing: 7.w,
      childAspectRatio: 78 / 30,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      scrollDirection: Axis.vertical,
      primary: false,
      children: tags
          .map((e) => GestureDetector(
                onTap: () {
                  _changeTagTitle(e.tagsTitle ?? '');
                },
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: tagTitle == e.tagsTitle
                          ? Colors.white.withValues(alpha: 0.3)
                          : Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: Text(
                      e.tagsTitle ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 13.w,
                          color: Colors.white.withValues(alpha: 0.8)),
                    )),
              ))
          .toList(),
    );
  }

  Widget _buildSortType() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ...sortTypes.map((e) => GestureDetector(
                onTap: () {
                  _changeSortType(e);
                },
                child: Text(
                  e,
                  style: TextStyle(
                      fontSize: 16.w,
                      color: sortType == e
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.6),
                      fontWeight:
                          sortType == e ? FontWeight.w500 : FontWeight.w400),
                ),
              )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      // floatHeaderSlivers: false,
      controller: _scrollController,
      // physics: const NeverScrollableScrollPhysics(),
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 3.w),
              child: const SpecialsModule(),
            ),
          ),
          // SliverToBoxAdapter(
          //   child: SizedBox(
          //     height: 3.w,
          //   ),
          // ),
          SliverToBoxAdapter(
            child: _buildTags(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 10.w,
            ),
          ),
          SliverToBoxAdapter(
            child: _buildSortType(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 10.w,
            ),
          )
        ];
      },
      body: EasyRefresh(
        controller: _easyRefreshController,
        onRefresh: () async {
          _pagingController.refresh();
        },
        onLoad: () async {},
        child: PagedMasonryGridView<int, VideoBaseModel?>(
          padding: EdgeInsets.only(left: 10, right: 10, bottom: 10.h),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: _pagingController,
          primary: true,
          // primary: true, // 必须设置为false
          // shrinkWrap: true, // 关键参数
          // physics: const ClampingScrollPhysics(), // 保持滚动连贯性
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel?>(
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              newPageErrorIndicatorBuilder: (context) => const NoData(),
              firstPageErrorIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => item != null
                  ? GeneralVideoCell.long(
                      key: Key(item.videoId.toString()),
                      coverImageUrl: item.coverImg[0] ?? '',
                      title: item.title ?? '',
                      playTime: item.playTime ?? 0,
                      watchNum: item.fakeWatchNum ?? 0,
                      videoType: item.videoType ?? 0,
                      price: item.price ?? 0,
                      videoId: item.videoId ?? 0
                      // videoId: 253104
                      )
                  : InsertAd(
                      adress: AdPlaceNameEnum.VIDEO_LIST_INSERT,
                      height: VideoBaseCell.smallImageHeight,
                      width: VideoBaseCell.smallWidth,
                      hasTitle: true,
                    )),

          gridDelegateBuilder: (int childCount) {
            return const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2);
          },
        ),
      ),
    );
  }
}
