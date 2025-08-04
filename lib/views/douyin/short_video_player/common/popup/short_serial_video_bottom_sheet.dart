import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:tik_tok_app/components/divider/default_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../../components/get_builder.dart';
import '../../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../components/short_widget/video_base_cell.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/video_base_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

class ShortSerialVideoBottomSheet extends AbstractBottomSheet {
  final int serialId;
  final String serialName;
  ShortSerialVideoBottomSheet(
      {required this.serialId, required this.serialName})
      : super(isScrolledControlled: true);

  @override
  Widget build() => _Widget(serialId, serialName);
}

class _Widget extends StatelessWidget {
  final int serialId;
  final String serialName;

  const _Widget(this.serialId, this.serialName);

  Widget _buildTitleRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                AppImagePath.short_serial,
                width: 16.w,
                height: 16.w,
              ),
              8.horizontalSpace,
              Text(
                serialName,
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
          Image.asset(
            AppImagePath.short_close_dialog_black,
            width: 24.w,
            height: 24.w,
          ).onTap(Get.back),
        ],
      );

  Widget _buildVideos(_Controller _) => BaseRefreshSimpleWidget(
        _,
        child: CustomScrollView(
          slivers: [
            Obx(
              () => HeightedGridView.sliver(
                crossAxisCount: 3,
                rowMainAxisAlignment: MainAxisAlignment.start,
                columnSpacing: 1.w,
                itemCount: _.data.length,
                itemBuilder: (ctx, i) =>
                    VideoBaseCell.smallVertical(video: _.data[i]),
                rowSepratorBuilder: (ctx, i) => 1.verticalSpaceFromWidth,
                noData: _.dataInited,
              ),
            ),
          ],
        ),
      );

  Widget _buildBody(_Controller _) => Container(
        constraints: BoxConstraints(maxHeight: 0.7.sh),
        decoration: BoxDecoration(
          color: COLOR.scaffoldBg,
          borderRadius: Styles.borderRadius.top(12.w),
        ),
        child: Column(
          children: [
            15.verticalSpaceFromWidth,
            _buildTitleRow().baseMarginHorizontal,
            15.verticalSpaceFromWidth,
            const DefaultDivider().baseMarginHorizontal,
            10.verticalSpaceFromWidth,
            Expanded(child: _buildVideos(_))
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => LocalGetBuilder(
        init: _Controller(serialId),
        builder: (_) => _buildBody(_),
      );
}

const _pageSize = 60;

class _Controller extends BaseRefreshSimpleController<VideoBaseModel> {
  final int serialId;
  _Controller(this.serialId);

  @override
  bool get useObs => true;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.getVideoSerialVideos(
        serialId: serialId,
        page: page,
        pageSize: _pageSize,
      );

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}
