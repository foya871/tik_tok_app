import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../components/auto_refresh/refresh_change_notifier.dart';
import '../../../model/blogger/collection_cell_model.dart';

class BloggerCollectionState {
  BloggerCollectionState() {
    ///Initialize variables
  }

  var tabs = ["播放最多", "收藏最多", "购买最多", "视频最多"];
  var tabIndex = 0.obs;

  var refreshController = RefreshController(initialRefresh: true);
  var refreshListener = RefreshChangeNotifier();
  var data = RxList<CollectionCellModel>.empty(growable: true);
}
