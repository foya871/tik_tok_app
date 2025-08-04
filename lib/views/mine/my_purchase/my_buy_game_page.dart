import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/model/game/game_list_model.dart';
import 'package:tik_tok_app/views/mine/my_purchase/my_buy_game_page_controller.dart';

import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../adult_games/views/adult_games_item_view.dart';

class MyBuyGamePage extends GetView<MyBuyGamePageController> {
  const MyBuyGamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, GameListModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.all(14.w),
          builderDelegate: PagedChildBuilderDelegate<GameListModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return AdultGamesItemView(
                  game: value,
                  buyAction: () {
                    return Future.value((value, 0));
                  },
                );
              })),
    );
  }
}
