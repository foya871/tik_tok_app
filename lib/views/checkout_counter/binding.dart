import 'package:get/get.dart';
import 'package:tik_tok_app/modules/gold_coin_exchange/bindings.dart';
import 'package:tik_tok_app/modules/wallet_center/bindings.dart';
import 'package:tik_tok_app/modules/vip_center/bindings.dart';

import 'controller.dart';

class CheckoutCounterBinding implements Bindings {
  @override
  void dependencies() {
    VipModuleBinding().dependencies();
    GoldCoinBinding().dependencies();
    GoldCoinExchangeBinding().dependencies();
    Get.lazyPut<CheckoutCounterController>(() => CheckoutCounterController());
  }
}
