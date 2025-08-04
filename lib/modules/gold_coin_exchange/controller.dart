// import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:tik_tok_app/http/http_service.dart';
// import 'package:tik_tok_app/model/goods_card_cell_model/goods_card_cell_model.dart';
import 'package:tik_tok_app/services/user_service.dart';

class GoldCoinExchangeController extends GetxController {
  final userService = Get.find<UserService>();

  num get gold => userService.assets.gold ?? 0;

  // /// ai
  // RxList<GoodsCardCellModel> type1List = <GoodsCardCellModel>[].obs;

  // /// 约炮
  // RxList<GoodsCardCellModel> type2List = <GoodsCardCellModel>[].obs;

  // /// 游戏
  // RxList<GoodsCardCellModel> type3List = <GoodsCardCellModel>[].obs;

  // /// 裸聊
  // RxList<GoodsCardCellModel> type4List = <GoodsCardCellModel>[].obs;

  List<(String, int)> tabList = [
    // ('AI', 1),
    ('约炮', 2),
    ('游戏', 3),
    ('裸聊', 4),
  ];

  // void getGoldCoinExchangeList(int type) async {
  //   try {
  //     final result = await httpInstance.get(
  //         url: "goodsCard/list",
  //         queryMap: {"type": type},
  //         complete: GoodsCardCellModel.fromJson);
  //     switch (type) {
  //       case 1:
  //         type1List.value = result;
  //         break;
  //       case 2:
  //         type2List.value = result;
  //         break;
  //       case 3:
  //         type3List.value = result;
  //         break;
  //       case 4:
  //         type4List.value = result;
  //         break;
  //       default:
  //         break;
  //     }
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  // }
}
