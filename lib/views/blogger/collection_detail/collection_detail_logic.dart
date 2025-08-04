import 'package:tik_tok_app/utils/utils.dart';
import 'package:get/get.dart';

import '../../../components/auto_refresh/refresh_change_notifier.dart';
import '../../../components/popups/collect_pay_type_bottom_sheet.dart';
import '../../../http/service/api_service.dart';
import '../../../model/blogger/collection_video_model.dart';
import '../../../model/up/collection_model.dart';
import 'collection_detail_state.dart';

class CollectionDetailLogic extends GetxController {
  final CollectionDetailState state = CollectionDetailState();

  @override
  void onInit() {
    state.choiceId = Get.arguments["choiceId"];
    loadData();
    super.onInit();
  }

  var page = 1;
  void loadCollection(bool refresh) {
    if (refresh) {
      page = 1;
    }
    httpInstance
        .get(
            url: '/video/getChoiceVideo',
            queryMap: {
              "page": page,
              "pageSize": 10,
              "choiceId": state.choiceId
            },
            complete: CollectionVideoModel.fromJson)
        .then((result) {
      page++;
      RefreshChangeNotifier.loadData(
          refresh, state.refreshListener, state.data, result);
    });
  }

  void showPayDialog() {
    if (notEmpty(state.model.value.choiceId)) {
      showCollectPayTypeBottomSheet(state.model.value, () {
        loadCollection(true);
      });
    }
  }

  void loadData() {
    httpInstance
        .get(
            url: "/video/getChoiceDetail",
            queryMap: {"choiceId": state.choiceId},
            complete: CollectionModel.fromJson)
        .then((result) {
      state.model.value = result;
    });
  }
}
