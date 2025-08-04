import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/safe_state.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/divider/default_divider.dart';
import '../../../../../components/easy_button.dart';
import '../../../../../components/easy_load_switch.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/service/api_service.dart';
import '../../../../../model/video_base_model.dart';
import '../../../../../services/storage_service.dart';
import '../../../../../services/user_service.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/logger.dart';
import '../../../../../utils/m3u8_download/m3u8_download_record.dart';
import '../short_download_button.dart';
import '../short_v_p_playspeed_switch.dart';
import 'short_share_dialog.dart';

class ShortSettingsBottomSheet extends AbstractBottomSheet {
  final VideoBaseModel video;
  ShortSettingsBottomSheet(this.video) : super(isScrolledControlled: true);
  @override
  Widget build() => _Widget(video);
}

class _Widget extends StatefulWidget {
  final VideoBaseModel video;
  const _Widget(this.video);

  @override
  State<_Widget> createState() => _State();
}

class _State extends SafeState<_Widget> {
  late double _playSpeed;
  late bool _autoNext;
  late bool _listMode;
  late bool _asHome;

  StorageService get storageService => Get.find<StorageService>();

  ///下载次数
  int _downloadNum = 0;
  @override
  void initState() {
    _playSpeed = storageService.shortSettingPlaySpeed;
    _autoNext = storageService.shortSettingAutoNext;
    _listMode = storageService.shortSettingListMode;
    _asHome = storageService.shortSettingAsHome;
    _fetchCanDownLoadNum();
    super.initState();
  }

  ///获取下载次数
  void _fetchCanDownLoadNum() async {
    await Get.find<UserService>().updateAPIUserInfo();
    _downloadNum = Get.find<UserService>().user.canDownloadNum ?? 0;
    setState(() {});
  }

  ///上报 服务器要-1
  void _reportDownloadRecord() async {
    final resp = await httpInstance.get(url: "sys/get/downloadNum");
    _fetchCanDownLoadNum();
    if (resp is Map && resp.keys.contains("downloadNum")) {
      final _ = resp["downloadNum"];
      if (_ == null || _ == 0) {
        logger.d('没下载次数了!');
      }
    }
  }

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_dialog_white,
        width: 18.w,
        height: 18.w,
      ).onOpaqueTap(Get.back);

  Widget _buildTile(
          {required String text, required Widget right, VoidCallback? onTap}) =>
      EasyButton.child(
        Row(
          children: [
            Text(text,
                style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.color_333333,
                    fontWeight: FontWeight.w600)),
            const Spacer(),
            right
          ],
        ),
        onTap: onTap,
      );

  Widget _buildSpeedSetting() => _buildTile(
        text: '播放速度',
        right: ShortVPPlayspeedSwitch(
          speeds: const [0.5, 1.0, 1.5, 2.0],
          currentSpeed: _playSpeed,
          onChange: (v) => _playSpeed = v,
        ),
      );

  Widget _buildDownloadSetting() => _buildTile(
        text: '下载视频',
        right: Row(
          children: [
            Text(
              '剩$_downloadNum次',
              style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 13.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            10.horizontalSpace,
            ShortDownloadButton(
              M3u8DownloadRecord.videoBase(widget.video),
              downloadNum: _downloadNum,
              onTap: () {
                ///上报
                _reportDownloadRecord();
              },
            ),
          ],
        ),
      );

  Widget _buildShare() => _buildTile(
        text: '分享',
        right: Text(
          '分享1人，获得5次下载权限',
          style: TextStyle(
            color: COLOR.color_666666,
            fontSize: 13.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          Get.back();
          ShortShareDialog(widget.video.videoId).show();
        },
      );

  Widget _buildSwitch(bool initValue, ValueCallback<bool> onChange) =>
      EasyLoadSwitch(
        initValue: initValue,
        activeColor: COLOR.color_f50d4b,
        width: 52.w,
        height: 24.w,
        inactiveColor: COLOR.color_EEEEEE.withValues(alpha: 0.5),
        futureGetter: () => Future.value(true), // 什么都不做，直接toggle
        activeThumbColor: COLOR.white,
        inactiveThumbColor: COLOR.color_999999,
        onChange: onChange,
      );

  Widget _buildAutoPlayNext() => _buildTile(
        text: '自动播放',
        right: _buildSwitch(
          _autoNext,
          (v) => _autoNext = v,
        ),
      );

  Widget _buildListMode() => _buildTile(
        text: '视频双页',
        right: _buildSwitch(
          _listMode,
          (v) => _listMode = v,
        ),
      );

  Widget _buildAsHome() => _buildTile(
        text: '视频设为首页',
        right: _buildSwitch(
          _asHome,
          (v) => _asHome = v,
        ),
      );

  Widget _buildBtn() => EasyButton(
        '确定',
        textStyle: TextStyle(
          color: COLOR.color_f50b4c,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
        height: 51.w,
        onTap: () async {
          await storageService.setShortSettings(
            playSpeed: _playSpeed,
            autoNext: _autoNext,
            listMode: _listMode,
            asHome: _asHome,
          );
          Get.back();
        },
      );

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(10.w),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                children: [
                  20.verticalSpaceFromWidth,
                  _buildClose().centerRight,
                  14.verticalSpaceFromWidth,
                  _buildSpeedSetting(),
                  16.verticalSpaceFromWidth,
                  _buildDownloadSetting(),
                  16.verticalSpaceFromWidth,
                  _buildShare(),
                  21.verticalSpaceFromWidth,
                ],
              ).baseMarginHorizontal,
              DefaultDivider(thickness: 4.w),
              Column(
                children: [
                  16.verticalSpaceFromWidth,
                  _buildAutoPlayNext(),
                  16.verticalSpaceFromWidth,
                  _buildListMode(),
                  16.verticalSpaceFromWidth,
                  _buildAsHome(),
                  20.verticalSpaceFromWidth,
                ],
              ).baseMarginHorizontal,
              DefaultDivider(thickness: 4.w),
              _buildBtn(),
            ],
          ),
        ),
      );
}
