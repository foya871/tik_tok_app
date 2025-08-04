import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tuple/tuple.dart';

import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/game/game_list_model.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

class AdultGamesController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;
  final List<Tuple2<String, int>> tabs = const [
    Tuple2("最新", 2),
    Tuple2("最热", 1),
    Tuple2("已购", 3),
  ];
  final RxInt index = 0.obs;

  final refreshController = EasyRefreshController();

  Map<int, PagingController<int, dynamic>> pagingControllers = {
    2: PagingController(firstPageKey: 1),
    1: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };

  Map<int, int> pageIndexes = {
    2: 1,
    1: 1,
    3: 1,
  };

  final hostTypes = {0: 'Android/PC', 1: 'Android', 2: 'PC'};

  void fetchGames({required bool isRefresh, required int type}) async {
    if (!pagingControllers.containsKey(type)) return;

    if (isRefresh) {
      pageIndexes[type] = 1;
      pagingControllers[type]!.refresh();
    }

    List<GameListModel> resp = [];
    if (type == 3) {
      resp = await Api.fetchPurchasedGameList(pageIndexes[type]!, 20);
    } else {
      resp = await Api.fetchGameList(type, pageIndexes[type]!, 20);
    }

    final dataWithAds = getAndInsertAdsIntoList(resp);

    if (resp.isNotEmpty) {
      pagingControllers[type]!.appendPage(dataWithAds, pageIndexes[type]!);
      pageIndexes[type] = pageIndexes[type]! + 1;
    } else {
      pagingControllers[type]!.appendLastPage([]);
    }
  }

  List<dynamic> getAndInsertAdsIntoList(List<GameListModel> list) {
    final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.MEET_LIST);
    if (ad == null) return list;

    var insertGap = initRuleIntervalNum(AdPlaceNameEnum.MEET_LIST);
    insertGap = insertGap == 0 ? 5 : insertGap;

    return insertAdIntoList(list, ad, insertGap);
  }

  List<dynamic> insertAdIntoList<T>(
      List<dynamic> list, AdvertisementInfos? ad, int insertGap) {
    List<dynamic> result = [];
    int count = 0;

    for (var item in list) {
      result.add(item);
      count++;
      if (count == insertGap) {
        result.add(ad);
        count = 0;
      }
    }

    return result;
  }

  /// 返回(game, errorCode), errorCode: 0：成功，1：输入游戏数据无效， 2：金币余额不足，
  Future<(GameListModel?, int)> confirmBuyGame(GameListModel game) async {
    if (game.priceGold == null || game.gameId == null) {
      return (null, 1);
    }
    if (game.priceGold == 0) {
      return (await networkForBuyGame(game.gameId!), 0);
    } else {
      ///去除金币不足的限制因为有赠送游戏购买次数的情况
      // final userService = Get.find<UserService>();
      // final canUnlock = userService.checkGold(game.priceGold!);
      // if (canUnlock) {
      return (await networkForBuyGame(game.gameId!), 0);
      // } else {
      // return (null, 2);
      // }
    }
  }

  Future<GameListModel?> networkForBuyGame(int gameId) async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.buyGame(gameId);
        });
    if (resp != null) {
      final currentType = tabs[index.value].item2;
      updateGameBuyStatus(gameId, currentType);
      fetchGames(isRefresh: true, type: tabs[2].item2);
    }
    return resp;
  }

  void updateGameBuyStatus(int gameId, int type) {
    final pagingController = pagingControllers[type];
    if (pagingController == null) return;

    final currentItems = pagingController.itemList;
    if (currentItems == null) return;

    final index = currentItems.indexWhere((item) {
      if (item is GameListModel) {
        return item.gameId == gameId;
      }
      return false;
    });

    if (index >= 0) {
      final updatedItems = List<dynamic>.from(currentItems);
      final game = currentItems[index] as GameListModel;
      updatedItems[index] = game.copyWith(buyGame: true);

      // 替换页面数据，注意保留分页状态
      final nextPageKey = pageIndexes[type];
      pagingController.value = PagingState(
        itemList: updatedItems,
        nextPageKey: nextPageKey,
        error: null,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    ever(index, (index) {
      tabController.animateTo(index);
    });
  }
}
