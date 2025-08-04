import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/short_widget/video_base_cell.dart';
import 'package:tik_tok_app/components/short_widget/video_base_or_ad_cell.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/model/video_base_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/ad_utils.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../event_bus/events/events.dart';
import 'focus_page_controller.dart';

class FocusPage extends StatefulWidget {
  const FocusPage({super.key});

  @override
  State<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends State<FocusPage> {
  FocusPageController logic = Get.find<FocusPageController>();
  late StreamSubscription<FollowEvent> subscription;
  @override
  void initState() {
    super.initState();
    subscription = EventBusInst.listen<FollowEvent>((event) async {
      await logic.getFocusItems();
      setState(() {});
    });
    logic.pagingController.addPageRequestListener((pageKey) {
      logic.queryInfodata(pageKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FocusPageController>(
      builder: (_) {
        return Scaffold(
          body: logic.focusItems.isEmpty ? _buildBody() : _buildPage(),
        );
      },
    );
  }

  _buildBody() {
    return RefreshIndicator(
        onRefresh: () async {
          await logic.getFocusItems();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: 104.w,
                child: ListView.builder(
                  padding: EdgeInsets.only(left: 14.w, right: 14.w),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    var blogger = logic.recommendItems[index];
                    return Column(
                      children: [
                        ImageView(
                          src: blogger.logo ?? "",
                          width: 60.w,
                          height: 60.w,
                          borderRadius: BorderRadius.circular(60),
                        ).onOpaqueTap(
                          () async {
                            await Get.toUserPage(userId: blogger.userId ?? 0);
                            logic.getFocusItems();
                          },
                        ),
                        Text(blogger.nickName ?? "",
                            style: TextStyle(
                              fontSize: 13.w,
                              color: COLOR.white,
                            )).marginOnly(top: 6.w),
                      ],
                    );
                  },
                  itemCount: logic.recommendItems.length,
                ),
              ),
              SizedBox(
                  height: MediaQuery.of(context).size.height - 200,
                  child: const NoData(tips: "还未关注任何博主"))
            ],
          ),
        ));
  }

  _buildPage() {
    return RefreshIndicator(
        onRefresh: (() => Future.sync(() => logic.getFocusItems())),
        child: PagedMasonryGridView<int, dynamic>(
          padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: logic.pagingController,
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
                      final items = logic.pagingController.itemList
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
        ));
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }
}
