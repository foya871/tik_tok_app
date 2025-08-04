import 'package:tik_tok_app/http/api/api.dart';
import 'package:get/get.dart';

import '../../../components/pay/model/vip_model.dart';
import '../../../services/user_service.dart';

class VipPageController extends GetxController {
  final userService = Get.find<UserService>();

  RxList<VipModel> vipList = <VipModel>[].obs;
  Rx<VipModel> currentVipCard = VipModel().obs;

  @override
  void onReady() {
    super.onReady();
    _getVipCards();
  }

  _getVipCards() {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        vipList.assignAll(response.vipCardList ?? []);
        currentVipCard.value = vipList.first;
      }
    });
  }
}
