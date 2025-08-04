import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/routes/routes.dart';

import '../../../http/service/api_service.dart';
import '../../../model/search/hot_search_word_model.dart';
import '../../../services/storage_service.dart';
import 'hot_search_rank_state.dart';

class HotSearchRankLogic extends GetxController
    with GetSingleTickerProviderStateMixin {
  final HotSearchRankState state = HotSearchRankState();
  final service = Get.find<StorageService>();
  RxList<String> history = <String>[].obs;
  final PagingController<int, HotSearchWordModel> pagingController =
      PagingController(firstPageKey: 1);
  @override
  void onInit() {
    history.value = service.history;
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      loadData();
    });
  }

  void loadData() {
    httpInstance
        .get(
            url: '/search/hotSearchRankMore',
            complete: HotSearchWordModel.fromJson)
        .then((value) {
      // state.hotWord.value = value;
      pagingController.appendLastPage(value);
      // RefreshChangeNotifier.loadData(
      //     true, state.refreshListener, state.hotWord, value);
    });
  }

  startToSearch(String key) {
    if (key.isEmpty) {
      return;
    }
    addHistory(key);
    history.value = service.history;
    Get.toSearchResult(key);
    EventBusInst.fire(SearchEvent(key));
  }

  void addHistory(String v) {
    if (v.isNotEmpty && service.history.contains(v)) {
      service.history.remove(v);
    }
    service.setHistory(v);
  }
}
