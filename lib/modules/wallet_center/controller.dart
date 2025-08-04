import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/pay/model/gold_model.dart';
import 'package:tik_tok_app/components/pay/model/recharge_request_model.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';
import 'package:tik_tok_app/components/pay/pay_utils.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/services/user_service.dart';

class GoldCoinController extends GetxController {
  final userService = Get.find<UserService>();
  RxList<GoldModel> goldList = <GoldModel>[].obs;

  Rx<GoldModel> currentGoldCard = GoldModel().obs;

  Rx<RechargeTypeModel> currentRechargeType = RechargeTypeModel.empty().obs;

  num get gold => userService.assets.gold ?? 0;

  @override
  void onReady() {
    super.onReady();
    _getVipCards();
  }

  void setGoldCard(GoldModel card) {
    currentGoldCard.value = card;
    currentRechargeType.value = (card.types ?? []).isNotEmpty
        ? card.types!.first
        : RechargeTypeModel.empty();
  }

  void setPayType(RechargeTypeModel type) {
    currentRechargeType.value = type;
  }

  _getVipCards() {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        goldList.assignAll(response.goldVipList ?? []);

        currentGoldCard.value = goldList.first;
        currentRechargeType.value =
            goldList.first.types?.first ?? RechargeTypeModel.empty();
      }
    });
  }

  Future<void> pay() async {
    try {
      final rechargeRequest = RechargeRequestModel(
        money: currentGoldCard.value.price.toString(),
        nums: 1,
        purType: 3,
        rechType: currentRechargeType.value.rechType.toString(),
        source: 0,
        targetId: currentGoldCard.value.goldId ?? 0,
      );
      await PayUtils.startPay(rechargeRequest, () {
        Get.find<UserService>().updateAll();
      });
      showToast('购买成功');
    } catch (e) {
      showToast('购买失败');
    } finally {
      Get.find<UserService>().updateAll();
    }
  }
}
