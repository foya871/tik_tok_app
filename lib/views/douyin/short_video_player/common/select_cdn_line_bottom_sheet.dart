import 'dart:async';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/views/douyin/short_video_player/common/popup/select_line_not_vip_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_page/base_error_widget.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../../player/views/av_player_loading.dart';

class SelectCdnLineBottomSheet extends AbstractBottomSheet {
  static Future<List<CdnRsp>?>? cdnLinesFuture;
  final String currentId;
  final ValueCallback<CdnRsp>? onTap;
  SelectCdnLineBottomSheet({
    required this.currentId,
    required this.onTap,
  }) : super(isScrolledControlled: true);
  @override
  Widget build() => _SelectLineWidget(currentId, onTap);
}

class _SelectLineWidget extends StatefulWidget {
  final String currentId;
  final ValueCallback<CdnRsp>? onTap;
  const _SelectLineWidget(this.currentId, this.onTap);
  @override
  State<_SelectLineWidget> createState() => _State();
}

class _State extends SafeState<_SelectLineWidget> {
  Future<List<CdnRsp>?>? _cdnLinesFuture; // 共用
  CancelToken? _cancelToken;

  @override
  void initState() {
    _resetReq();
    super.initState();
  }

  @override
  void dispose() {
    _cancelToken?.cancel();
    super.dispose();
  }

  void _resetReq() {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();
    _cdnLinesFuture = Api.fetchCdnLines(canelToken: _cancelToken);
  }

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(12.w),
        ),
        padding: EdgeInsets.only(
          top: 15.w,
          left: 14.w,
          right: 14.w,
          bottom: ScreenUtil().bottomBarHeight + 20.w,
        ),
        child: FutureBuilder(
          future: _cdnLinesFuture!,
          builder: (context, snapshot) {
            switch (snapshot.connectionState) {
              case ConnectionState.done:
                if (snapshot.hasError ||
                    snapshot.data == null ||
                    snapshot.data!.isEmpty) {
                  return BaseErrorWidget(
                    onTap: () => setState(() => _resetReq()),
                  );
                } else {
                  return _buildContent(snapshot.data!);
                }
              default:
                return SizedBox(height: 150.w, child: const AvPlayerLoading());
            }
          },
        ),
      );

  Widget _buildTitleRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox.shrink(),
          Text(
            '选择线路',
            style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 16.w,
                fontWeight: FontWeight.w500),
          ),
          Image.asset(
            AppImagePath.short_close_dialog_white,
            width: 24.w,
            height: 24.w,
          ).onTap(Get.back),
        ],
      );

  bool _isCurrent(CdnRsp line) => line.id == widget.currentId;

  Widget _buildOneLine(CdnRsp line) => Badge(
        label: line.vip
            ? Image.asset(
                AppImagePath.short_vip_line_badge,
                width: 24.w,
                height: 12.w,
              )
            : null,
        offset: Offset(-15.w, 0),
        backgroundColor: COLOR.transparent,
        child: EasyButton(
          line.line,
          width: 106.w,
          height: 40.w,
          backgroundColor: _isCurrent(line)
              ? COLOR.color_ff004e.withValues(alpha: 0.05)
              : COLOR.color_EEEEEE,
          borderColor: _isCurrent(line) ? COLOR.color_ff004e : null,
          borderRadius: Styles.borderRadius.all(4.w),
        ),
      ).onTap(() {
        if (line.vip && !Get.find<UserService>().isVIP) {
          SelectLineNotVipDialog().show();
          return;
        }
        Get.back();
        widget.onTap?.call(line);
      });

  Widget _buildLines(List<CdnRsp> lines) => SingleChildScrollView(
        child: Column(
          spacing: 10.w,
          mainAxisSize: MainAxisSize.min,
          children: lines
              .slices(3)
              .map(
                (s) => Row(
                  spacing: 7.w,
                  children: s.map((line) => _buildOneLine(line)).toList(),
                ),
              )
              .toList(),
        ),
      );

  Widget _buildContent(List<CdnRsp> lines) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTitleRow(),
          21.verticalSpaceFromWidth,
          _buildLines(lines),
        ],
      );
}
