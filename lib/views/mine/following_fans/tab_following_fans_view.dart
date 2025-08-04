import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../http/api/api.dart';
import '../../../components/app_bg_view.dart';
import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../model/mine/fans_follower_model.dart';
import '../../../utils/color.dart';

class TabFollowingFansView extends StatefulWidget {
  final int type;

  const TabFollowingFansView({super.key, required this.type});

  @override
  State<TabFollowingFansView> createState() => _TabFollowingFansViewState();
}

class _TabFollowingFansViewState extends State<TabFollowingFansView> {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, FansFollowerModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  getHttpDatas({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
    }
    Api.getFollowersFans(
      type: widget.type,
      page: pageIndex,
    ).then((response) {
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        }
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      refreshOnStart: true,
      onRefresh: () {
        getHttpDatas(isRefresh: true);
      },
      onLoad: () {
        getHttpDatas(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: pagingControllers,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<FansFollowerModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return _buildItemView(
              value.logo ?? "",
              value.nickName ?? "",
              widget.type == 1 ? true : value.attention ?? false,
              value.userId ?? 0,
            );
          },
        ),
        separatorBuilder: (BuildContext context, int index) => 10.verticalSpace,
      ),
    );
  }

  _buildItemView(
    String avatar,
    String nickname,
    bool attention,
    int userId,
  ) {
    var text = widget.type == 1
        ? attention
            ? "取消关注".obs
            : "关注".obs
        : attention
            ? "取消关注".obs
            : "回关".obs;
    return Row(
      children: [
        ImageView(
          src: avatar,
          width: 50.w,
          height: 50.w,
          borderRadius: BorderRadius.circular(25.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ),
        10.horizontalSpace,
        TextView(text: nickname, fontSize: 15.w, color: COLOR.white),
        const Spacer(),
        Obx(() => AppBgView(
              width: 80.w,
              height: 30.w,
              radius: 15.w,
              backgroundColor: text.value == "取消关注"
                  ? COLOR.color_A6323D
                  : COLOR.color_ff3c4d,
              text: text.value,
              textColor: text.value == "取消关注" ? COLOR.black : COLOR.white,
              textSize: 14.w,
              onTap: () async {
                LoadingView.singleton.wrapWidget(
                    context: Get.context!,
                    asyncFunction: () async {
                      final response = await Api.focusAction(
                        attention: attention,
                        userId: userId,
                      );
                      if (response) {
                        attention = !attention;
                        if (widget.type == 1) {
                          text.value = attention ? "取消关注" : "关注";
                        } else {
                          text.value = attention ? "取消关注" : "回关";
                        }
                      }
                    });
              },
            )),
      ],
    );
  }
}
