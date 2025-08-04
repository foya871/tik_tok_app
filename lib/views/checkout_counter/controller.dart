import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/modules/gold_coin_exchange/module.dart';
import 'package:tik_tok_app/modules/wallet_center/module.dart';
import 'package:tik_tok_app/modules/vip_center/module.dart';

class CheckoutCounterController extends GetxController {
  int currentIndex = 0;

  List<(String, Widget)> tabs = [
    ("购买会员", const VipModule()),
    ("金币充值", const GoldCoinModule()),
    ("金币兑换", const GoldCoinExchangeModule()),
  ];

  @override
  void onInit() {
    final tabIndex = int.parse(Get.parameters['tabIndex'] ?? '0');
    currentIndex = tabIndex;
    super.onInit();
  }
}
