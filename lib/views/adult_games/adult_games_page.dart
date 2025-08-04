import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/model/game/game_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/app_utils.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/adult_games/adult_games_controller.dart';
import 'package:tik_tok_app/views/adult_games/views/adult_games_item_view.dart';
import 'package:tik_tok_app/views/adult_games/views/tags_view.dart';

class AdultGamesPage extends GetView<AdultGamesController> {
  const AdultGamesPage({super.key});

  Widget _buildTabbar() {
    return SizedBox(
      height: 32.w,
      child: TagsView(
        options: controller.tabs.map((e) => e.item1).toList(),
        defaultIndex: controller.index.value,
        onSelected: (index) {
          controller.index.value = index!;
        },
      ),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabbar(),
        4.verticalSpace,
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs
                .map((e) => _buildContentView(type: e.item2).keepAlive)
                .toList(),
          ),
        ),
      ],
    ).paddingHorizontal(14.w);
  }

  Widget _buildContentView({required int type}) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () {
        controller.fetchGames(isRefresh: true, type: type);
      },
      onLoad: () {
        controller.fetchGames(isRefresh: false, type: type);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers[type]!,
        padding: EdgeInsets.symmetric(vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<dynamic>(
          firstPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          itemBuilder: (_, value, __) {
            if (value is GameListModel) {
              return AdultGamesItemView(
                game: value,
                buyAction: () {
                  return controller.confirmBuyGame(value);
                },
              );
            } else {
              return _buildADItem(value);
            }
          },
        ),
        separatorBuilder: (_, __) => 8.verticalSpace,
      ),
    );
  }

  _buildADItem(AdvertisementInfos ad) {
    return AppBgView(
      borderRadius: BorderRadius.circular(8.w),
      child: Stack(
        children: [
          ImageView(
            height: 100.w,
            width: double.infinity,
            src: ad.adImage ?? "",
            fit: BoxFit.cover,
          ),
          Positioned(
              right: 5.w,
              bottom: 6.w,
              child: ImageView(
                  width: 25.w,
                  height: 14.w,
                  src: AppImagePath.icons_game_list_ad))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: const TextView(text: "成人游戏"),
      ),
      body: _buildBodyView(),
    );
  }
}
