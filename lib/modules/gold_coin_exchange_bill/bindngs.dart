import 'package:get/get.dart';

import 'controller.dart';

class GoldCoinExchangeBillBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoldCoinExchangeBillController());
  }
}
