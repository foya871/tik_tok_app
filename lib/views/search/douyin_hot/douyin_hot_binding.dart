import 'package:get/get.dart';

import 'hot_search_rank_logic.dart';

class DouyinHotBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HotSearchRankLogic());
  }
}
