import 'package:get/get.dart';

import 'controller.dart';

class GoldCoinExchangeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GoldCoinExchangeController>(() => GoldCoinExchangeController());
  }
}
