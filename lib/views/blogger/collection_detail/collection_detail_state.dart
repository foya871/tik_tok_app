import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../components/auto_refresh/refresh_change_notifier.dart';
import '../../../model/blogger/collection_video_model.dart';
import '../../../model/up/collection_model.dart';

class CollectionDetailState {
  CollectionDetailState() {
    ///Initialize variables
  }

  var choiceId = 0;

  var model = CollectionModel().obs;

  var refreshController = RefreshController(initialRefresh: true);
  var refreshListener = RefreshChangeNotifier();
  var data = RxList<CollectionVideoModel>.empty(growable: true);
}
