import 'package:tik_tok_app/components/pay/model/gold_model.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:get/get.dart';

import '../../../services/user_service.dart';

class WalletPageController extends GetxController {
  final userService = Get.find<UserService>();

  RxList<GoldModel> goldList = <GoldModel>[].obs;
  Rx<GoldModel> currentGoldCard = GoldModel().obs;

  @override
  void onReady() {
    super.onReady();
    _getVipCards();
  }

  _getVipCards() {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        goldList.assignAll(response.goldVipList ?? []);

        currentGoldCard.value = goldList.first;
      }
    });
  }
}
