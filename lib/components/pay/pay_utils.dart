import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/diolog/loading/loading_view.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/logger.dart';

import 'enum_pay.dart';
import 'model/pay_link_model.dart';
import 'model/recharge_request_model.dart';
import 'model/recharge_type_model.dart';

import 'package:universal_html/html.dart';

class PayUtils {
  /// 支付方式验证和发起支付
  static checkPay({
    /// 支付金额
    required int amount,

    /// 支付数量
    required int payNumber,

    /// 购买类型
    required int purType,

    /// 来源?什么平台?
    required int source,

    /// 商品的ID
    required int payId,

    /// 余额
    required double balance,

    /// 金币
    required double gold,

    /// 当前支付方式
    required RechargeTypeModel currentPayType,

    /// 成功回调
    required Function()? onSuccess,
  }) async {
    if (currentPayType == RechargeTypeModel.empty()) {
      showToast("请选择支付方式");
      return;
    }

    PayType payType;
    if (currentPayType.isAlipay) {
      payType = PayTypeEnum.alipay;
    } else if (currentPayType.isWechat) {
      payType = PayTypeEnum.wechat;
    } else if (currentPayType.isUnion) {
      payType = PayTypeEnum.unionPay;
    } else if (currentPayType.isGold) {
      payType = PayTypeEnum.gold;
    } else {
      payType = PayTypeEnum.balance;
    }

    RechargeRequestModel rechargeRequest = RechargeRequestModel(
      money: "$amount",
      nums: payNumber,
      purType: purType,
      rechType: payType.toString(),
      source: source,
      targetId: payId,
    );

    if (payType == PayTypeEnum.balance) {
      if (balance < amount) {
        showToast("余额不足");
        return;
      }
    }
    if (payType == PayTypeEnum.gold) {
      if (gold < amount) {
        showToast("金币不足");
        return;
      }
    }

    await startPay(rechargeRequest, onSuccess);
  }

  /// 发起支付
  static startPay(RechargeRequestModel request, Function()? onSuccess) async {
    await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        WindowBase? newWindow;
        if (kIsWeb && request.rechType != '0') {
          newWindow = window.open('', '_blank');
        }

        try {
          final response = await httpInstance.post(
            url: 'rech/sumbit',
            body: request.toJson(),
            complete: PayLinkModel.fromJson,
          );

          if (request.rechType == "0") {
            onSuccess?.call();
          }

          if (response != null) {
            if (kIsWeb && newWindow != null) {
              newWindow.location.href = response.url;
            } else {
              jumpExternalAddress(response.url, null);
            }
          }
        } catch (e) {
          logger.e(e);
        }
      },
    );
  }
}
