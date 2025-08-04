import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/easy_button.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/game/game_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/app_utils.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';

class AdultGamesItemView extends StatelessWidget {
  AdultGamesItemView({
    super.key,
    required this.game,
    required this.buyAction,
  });

  final GameListModel game;

  /// 返回(game, errorCode), errorCode: 0：成功，1：输入游戏数据无效， 2：金币余额不足，
  final Future<(GameListModel?, int)> Function() buyAction;

  final hostTypes = {0: 'Android/PC', 1: 'Android', 2: 'PC'};

  _buildGameDownloadUrlGialog(GameListModel game) {
    return BaseConfirmDialog(
        titleText: "游戏下载链接",
        descWidget: TextView(
          text: game.downUrl ?? "",
          color: COLOR.color_666666,
          fontSize: 16.w,
          textAlign: TextAlign.center,
        ).paddingBottom(16.w),
        cancelText: "取消",
        cancelBorderRadius: BorderRadius.circular(8.w),
        confirmText: "复制链接",
        confirmBorderRadius: BorderRadius.circular(8.w),
        onConfirm: () {
          AppUtils.copyToClipboard(game.downUrl ?? "");
        }).show();
  }

  _buildGoldNotEnoughGialog() {
    final userService = Get.find<UserService>();
    final balance = userService.assets.gold ?? 0;
    return BaseConfirmDialog(
        titleText: "金币余额不足",
        descWidget: TextView(
          text: "金币余额:$balance",
          color: COLOR.color_666666,
          fontSize: 15,
        ).paddingBottom(16.w),
        cancelText: "取消",
        cancelBorderRadius: BorderRadius.circular(8.w),
        confirmText: "立即充值",
        confirmBorderRadius: BorderRadius.circular(8.w),
        onConfirm: () {
          Get.toWallet(
              fromPosition:
                  Jump2VipPageReportFromPositionTypeEnum.chengRenYouXi);
        }).show();
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(5.w),
      height: 106.w,
      child: Row(
        children: [
          6.horizontalSpace,
          ImageView(
            src: game.coverPicture ?? "",
            width: 112.w,
            height: 94.w,
            borderRadius: BorderRadius.circular(5.w),
          ),
          8.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                8.verticalSpace,
                TextView(
                  maxLines: 2,
                  text: game.gameName ?? "",
                  fontSize: 14.w,
                  color: Colors.white,
                ),
                const Spacer(),
                Row(
                  children: [
                    TextView(
                      text: hostTypes[game.hostType ?? 0]!,
                      color: Colors.white,
                      fontSize: 11.w,
                    ),
                    6.w.horizontalSpace,
                    Expanded(
                      child: TextView(
                        text: "${game.buyNum ?? 0}人已玩",
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 11.w,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                    2.horizontalSpace,
                    // if (game.buyGame != true)
                    EasyButton(
                      game.buyGame != true ? "${game.priceGold ?? 0}金币" : "下载",
                      textStyle: TextStyle(color: Colors.white, fontSize: 13.w),
                      height: 26.w,
                      borderRadius: BorderRadius.circular(3.w),
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      backgroundColor: COLOR.color_f50d4b,
                      enableLoading: true,
                      onTap: () async {
                        if (game.buyGame != true) {
                          final result = await buyAction();
                          if (result.$2 == 2) {
                            _buildGoldNotEnoughGialog();
                          } else if (result.$2 == 0 && result.$1 != null) {
                            _buildGameDownloadUrlGialog(result.$1!);
                          }
                          return;
                        }
                        _buildGameDownloadUrlGialog(game);
                      },
                    )
                  ],
                ),
                6.verticalSpace
              ],
            ).paddingRight(6.w),
          )
        ],
      ),
    );
  }
}
