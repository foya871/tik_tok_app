import 'package:flutter/services.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/pay/model/recharge_type_model.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

abstract class AppUtils {
  ///复制到粘贴板
  static Future<bool> copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  ///获取粘贴板的内容
  static Future<String> paste() async {
    var clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    return clipboardData?.text ?? '';
  }

  static String getVipTypeToImagePath(int vipType) {
    String imagePath = '';
    if (vipType == 2) {
      // imagePath = AppImagePath.mine_vip_card_id_week;
    } else if (vipType == 3) {
      // imagePath = AppImagePath.mine_vip_card_id_month;
    } else if (vipType == 4) {
      // imagePath = AppImagePath.mine_vip_card_id_season;
    } else if (vipType == 5) {
      // imagePath = AppImagePath.mine_vip_card_id_year;
    } else if (vipType == 7 || vipType == 8) {
      // imagePath = AppImagePath.mine_vip_card_id_area;
    }
    return imagePath;
  }

  ///获取支付图片
  static String getPayTypeToImagePath(
      {RechargeTypeModel? rechargeType, int payType = -1}) {
    if (payType > 0) {
      if (payType == 1) {
        return AppImagePath.app_default_pay_ali;
      } else if (payType == 2) {
        return AppImagePath.app_default_pay_wechat;
      } else if (payType == 3) {
        return AppImagePath.app_default_pay_ysf;
      } else if (payType == 4) {
        return AppImagePath.app_default_pay_gold;
      } else {
        return AppImagePath.app_default_pay_balance;
      }
    } else {
      if (rechargeType != null) {
        if (rechargeType.isAlipay) {
          return AppImagePath.app_default_pay_ali;
        } else if (rechargeType.isWechat) {
          return AppImagePath.app_default_pay_wechat;
        } else if (rechargeType.isUnion) {
          return AppImagePath.app_default_pay_ysf;
        } else if (rechargeType.isGold) {
          return AppImagePath.app_default_pay_gold;
        } else {
          return AppImagePath.app_default_pay_balance;
        }
      }
      return "";
    }
  }
}
