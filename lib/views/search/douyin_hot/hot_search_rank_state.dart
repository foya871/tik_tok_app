import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../model/search/hot_search_word_model.dart';
import '../../../model/search/rank_classify_model.dart';

class HotSearchRankState {
  HotSearchRankState() {
    ///Initialize variables
  }

  var classify = RxList<RankClassifyModel>.empty(growable: true);

  var tabIndex = 0.obs;
  final hotWord = <HotSearchWordModel>[].obs;

  var refreshController = EasyRefreshController();
  // var refreshListener = RefreshChangeNotifier();
}
