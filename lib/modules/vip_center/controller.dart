import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/pay/model/recharge_request_model.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';
import 'package:tik_tok_app/components/pay/model/vip_model.dart';
import 'package:tik_tok_app/components/pay/pay_utils.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/services/user_service.dart';

class VipModuleController extends GetxController {
  RxList<VipModel> vipList = <VipModel>[].obs;
  Rx<VipModel> currentVipCard = VipModel().obs;
  Rx<RechargeTypeModel> currentRechargeType = RechargeTypeModel.empty().obs;

  @override
  void onReady() {
    super.onReady();
    _getVipCards();
  }

  void setPayType(RechargeTypeModel type) {
    currentRechargeType.value = type;
  }

  void setVipCard(VipModel card) {
    currentVipCard.value = card;
    // if (card.types?.isNotEmpty) {

    // }
    currentRechargeType.value = (card.types ?? []).isNotEmpty
        ? card.types!.first
        : RechargeTypeModel.empty();
  }

  _getVipCards() async {
    try {
      final response = await Api.getVipGoldCards();
      if (response != null) {
        vipList.assignAll(response.vipCardList ?? []);
        currentVipCard.value = vipList.first;
        currentRechargeType.value =
            vipList.first.types?.first ?? RechargeTypeModel.empty();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> pay() async {
    try {
      final rechargeRequest = RechargeRequestModel(
        money: currentVipCard.value.disPrice.toString(),
        nums: 1,
        purType: 2,
        rechType: currentRechargeType.value.rechType.toString(),
        source: 0,
        targetId: currentVipCard.value.cardId ?? 0,
      );
      await PayUtils.startPay(rechargeRequest, () {
        Get.find<UserService>().updateAll();
      });
      showToast('购买成功');
    } catch (e) {
      showToast('购买失败');
      Get.find<UserService>().updateAll();
    }
  }
}
