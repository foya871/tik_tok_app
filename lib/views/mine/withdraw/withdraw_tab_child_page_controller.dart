import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/model/mine/withdraw_config_model.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../utils/logger.dart';

class WithdrawTabChildPageController extends GetxController {
  String tabName = "微信";
  Rx<WithdrawConfigModel> config = WithdrawConfigModel().obs;

  WithdrawTabChildPageController({required this.tabName});

  final userService = Get.find<UserService>();

  TextEditingController nameController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  List<String> tips = ['温馨提示：'].obs;

  @override
  onInit() {
    initData();
    super.onInit();
    getWithdrawalConfig();
  }

  initData() {
    if (tabName == "USDT") {
      accountController.text = "Tron(TRC20)";
    }
    addTips();
  }

  getWithdrawalConfig() {
    try {
      Api.getWithdrawalConfig().then((response) {
        if (response.isNotEmpty) {
          config.value = response.firstWhere(
            (element) => _getPayTypeByName(tabName) == element.payType,
            orElse: () => response.isNotEmpty
                ? response.first // 默认第一条
                : WithdrawConfigModel(),
          );
        }
      });
    } catch (e) {
      logger.e(e);
    }
  }

  int _getPayTypeByName(String name) {
    switch (name) {
      case "支付宝":
        return 1;
      case "微信":
        return 2;
      case "银行卡":
        return 3;
      case "USDT":
        return 4;
      default:
        return -1;
    }
  }

  List<String> addTips() {
    tips.clear();
    tips.add('温馨提示');
    tips.add('1.请填写正确的$tabName账号及姓名，如资料错误可能导致提现失败.');
    tips.add('2.提现到账时间为1-2个工作日，请留意$tabName账单状体.');
    tips.add('3.你的个人资料将严格保密，不会用于第三方.');
    tips.add('4.收益金额将暂存1个月，保证用户资金安全.');
    if (tabName == "USDT") {
      tips.add('5.USDT提现会扣除相应手续费， 按照打款当日时时汇率上浮约0.15计算.');
    }
    return tips;
  }

  ///申请提现
  applyWithdrawal() async {
    String name = nameController.text;
    if (name.trim().isEmpty) {
      showToast("姓名不能为空");
      return;
    }
    String account = accountController.text;
    if (account.trim().isEmpty) {
      showToast("账号不能为空");
      return;
    }
    String amount = amountController.text;
    if (amount.trim().isEmpty) {
      showToast("金额不能为空");
      return;
    }
    if (double.parse(amount) <= (config.value.minQuota ?? 100)) {
      showToast("金额最低提现100");
      return;
    }

    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.applyWithdrawal(
            money: amount,
            receiptName: name,
            accountNo: account,
            payType: tabName == "微信"
                ? 2
                : tabName == "支付宝"
                    ? 1
                    : tabName == "银行卡"
                        ? 3
                        : 4,
            purType: 2,
          ).then((response) {
            if (response) {
              showToast("提交成功");
            }
            Get.back();
          });
        });
  }
}
