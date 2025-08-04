import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/modules/gold_coin_bill/module.dart';
import 'package:tik_tok_app/modules/gold_coin_exchange_bill/module.dart';
import 'package:tik_tok_app/modules/vip_bill/module.dart';

class BillsController extends GetxController {
  static const _vipName = "购买会员";
  static const _goldCoinName = "金币充值";
  static const _goldCoinExchangeName = "金币兑换";

  final List<(String, Widget)> bills = [
    (_vipName, const VipBillModule()),
    (_goldCoinName, const GoldCoinBillModule()),
    (_goldCoinExchangeName, const GoldCoinExchangeBillModule()),
  ];

  final Rx<String> type = _vipName.obs;

  void changeType(String value) {
    type.value = value;
  }
}
