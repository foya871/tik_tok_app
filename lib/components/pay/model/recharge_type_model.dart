import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/components/pay/enum_pay.dart';

class RechargeTypeModel {
  final String name;

  ///余额支付：0001  支付宝支付：1001   微信支付：1002   银联支付：1003  金币支付：1004
  final String payMent;
  final String type;

  bool get isEmpty => payMent == "";

  bool get isBalance => payMent == "0001";

  bool get isAlipay => payMent == "1001";

  bool get isWechat => payMent == "1002";

  bool get isUnion => payMent == "1003";

  bool get isGold => payMent == "1004";

  int get rechType {
    switch (payMent) {
      case "0001":
        return PayTypeEnum.balance;
      case "1001":
        return PayTypeEnum.alipay;
      case "1002":
        return PayTypeEnum.wechat;
      case "1003":
        return PayTypeEnum.unionPay;
      case "1004":
        return PayTypeEnum.gold;
      default:
        return PayTypeEnum.balance;
    }
  }

  RechargeTypeModel.empty()
      : name = '',
        payMent = '',
        type = '';

  RechargeTypeModel.balance()
      : name = '余额',
        payMent = "0001",
        type = 'fixedBalance';

  RechargeTypeModel.gold()
      : name = '金币',
        payMent = "1004",
        type = 'fixedGold';

  RechargeTypeModel.fromJson(Map<String, dynamic> json)
      : name = json.asString('name'),
        payMent = json.asString('payMent'),
        type = json.asString('type');

  Map<String, dynamic> toJson() => {
        'name': name,
        'payMent': payMent,
        'type': type,
      };

  static dynamic toBean(dynamic json) => RechargeTypeModel.fromJson(json);
}
