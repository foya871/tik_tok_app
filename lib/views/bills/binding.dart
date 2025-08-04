import 'package:get/get.dart';
import 'package:tik_tok_app/modules/gold_coin_bill/bindngs.dart';
import 'package:tik_tok_app/modules/gold_coin_exchange_bill/bindngs.dart';
import 'package:tik_tok_app/modules/vip_bill/bindngs.dart';

import 'controller.dart';

class BillsBinding implements Bindings {
  @override
  void dependencies() {
    VipBillBindings().dependencies();
    GoldCoinBillBindings().dependencies();
    GoldCoinExchangeBillBindings().dependencies();
    Get.lazyPut<BillsController>(() => BillsController());
  }
}
