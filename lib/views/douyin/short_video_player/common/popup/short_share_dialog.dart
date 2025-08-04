import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/easy_button.dart';
import '../../../../../components/easy_toast.dart';
import '../../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../components/save_screen/save_screen.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../services/user_service.dart';
import '../../../../../utils/ad_jump.dart';
import '../../../../../utils/app_utils.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';
import '../../../../player/views/av_player_loading.dart';

class ShortShareDialog extends AbstractDialog {
  final int? videoId;
  ShortShareDialog(this.videoId) : super(backgroundColor: COLOR.transparent);

  @override
  Widget build() => _Widget(videoId);
}

class _Widget extends StatefulWidget {
  final int? videoId;
  const _Widget(this.videoId);

  @override
  State<_Widget> createState() => _WidgetState();
}

class _WidgetState extends SafeState<_Widget> {
  final imageController = WidgetsToImageController();
  String? shareUrl;
  bool isLoading = false;
  @override
  void initState() {
    _initShare();
    super.initState();
  }

  void _initShare() async {
    isLoading = true;
    if (widget.videoId != null) {
      final resp = await Api.getSharedLinkByVideoId(widget.videoId!);
      setState(() {
        isLoading = false;
        shareUrl = resp?.url;
      });
    } else {
      final resp = await Api.getSharedLink();
      setState(() {
        isLoading = false;
        shareUrl = resp?.url;
      });
    }
  }

  void _onTapCapture() async {
    try {
      final png = await imageController.capture();
      if (png == null) return;
      final ok = await SaveScreen.savePng(png);
      EasyToast.show(ok ? '保存成功' : '保存失败');
    } catch (e) {
      EasyToast.show('保存失败');
    }
  }

  void _onTapCopy() {
    if (shareUrl == null) {
      EasyToast.show('正在先获取分享链接');
      return;
    }
    AppUtils.copyToClipboard(shareUrl!);
  }

  void _onTapUrl() {
    if (shareUrl == null) {
      EasyToast.show('正在先获取分享链接');
      return;
    }
    jumpExternalAddress(shareUrl!, null);
  }

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_dialog_circle,
        width: 30.w,
        height: 30.w,
      ).onTap(Get.back);

  Widget _buildTopContent() => Column(
        children: [
          Text(
            '官方地址',
            style: TextStyle(
              color: COLOR.black,
              fontSize: 14.w,
            ),
          ),
          6.verticalSpaceFromWidth,
          Text(
            shareUrl ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: COLOR.color_00D3E5,
              fontSize: 13.w,
            ),
          ).onTap(_onTapUrl),
          7.verticalSpaceFromWidth,
          Text(
            '因包含成人内容，如微信、QQ等APP无法打开时，请使用浏览器扫码或复制链接到浏览器打开，访问官方地址并输入邀请码注册登录',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 10.w,
            ),
          )
        ],
      );

  Widget _buildQrCode() => Container(
        decoration: BoxDecoration(
          border: Border.all(color: COLOR.color_333333),
          borderRadius: Styles.borderRadius.all(6.w),
        ),
        width: 70.w,
        height: 70.w,
        alignment: Alignment.center,
        child: shareUrl == null
            ? const AvPlayerLoading(width: 45, height: 30)
            : QrImageView(
                padding: EdgeInsets.zero,
                data: shareUrl!,
                size: 58.w,
                backgroundColor: Colors.white,
              ),
      );

  Widget _buildQrCodeTips() => Text(
        '推荐使用\nUC/夸克/chrome谷歌浏览器',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 12.w,
        ),
      );

  Widget _buildInviteCode() => Container(
        width: 162.w,
        height: 26.w,
        decoration: BoxDecoration(
          color: COLOR.black,
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Row(
          children: [
            Text(
              '邀请码',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 13.w,
                fontWeight: FontWeight.w500,
              ),
            ).marginHorizontal(8.w),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  color: COLOR.white,
                  borderRadius: Styles.borderRadius.all(4.w),
                ),
                height: 25.w,
                width: double.infinity,
                alignment: Alignment.center,
                child: Text(
                  Get.find<UserService>().user.inviteCode ?? '',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ).marginRight(1.w),
            )
          ],
        ),
      );

  Widget _buildBottomContent() => Row(
        children: [
          _buildQrCode(),
          8.horizontalSpace,
          Column(
            children: [
              _buildQrCodeTips(),
              8.horizontalSpace,
              _buildInviteCode(),
            ],
          ),
        ],
      );

  Widget _buildContent() => WidgetsToImage(
        controller: imageController,
        child: Container(
          width: 280.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImagePath.short_share_bg),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTopContent().marginHorizontal(19.w),
              _buildBottomContent().marginHorizontal(19.w),
            ],
          ).marginOnly(top: 224.w, bottom: 20.w),
        ),
      );

  Widget _buildOneBtn(String text, VoidCallback onTap) => EasyButton(
        text,
        width: 124.w,
        height: 40.w,
        textStyle: TextStyle(
          fontSize: 14.w,
          color: COLOR.white,
          fontWeight: FontWeight.w500,
        ),
        borderRadius: Styles.borderRadius.all(6.w),
        backgroundColor: COLOR.color_f50d4b,
        onTap: onTap,
      );

  Widget _buildBtns() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildOneBtn('保存图片分享', _onTapCapture),
          _buildOneBtn('复制链接分享', _onTapCopy)
        ],
      );

  @override
  Widget build(BuildContext context) => Container(
        width: 280.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildClose().centerRight,
            20.verticalSpaceFromWidth,
            _buildContent(),
            20.verticalSpaceFromWidth,
            _buildBtns()
          ],
        ),
      );
}
