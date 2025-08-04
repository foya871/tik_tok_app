import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/rich_text_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/color.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/announcement/announcement.dart';
import 'system_message_detail_page_controller.dart';

class SystemMessageDetailPage
    extends GetView<SystemMessageDetailPageController> {
  const SystemMessageDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      appBar: AppBar(
        backgroundColor: COLOR.transparent,
        shadowColor: COLOR.transparent,
        title: Obx(() {
          return Text('${controller.title}');
        }),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
            child: EasyRefresh(
          controller: controller.refreshController,
          refreshOnStart: true,
          onRefresh: () => controller.getSystemMessage(isRefresh: true),
          onLoad: () => controller.getSystemMessage(isRefresh: false),
          child: PagedListView.separated(
            pagingController: controller.pagingControllers,
            padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 15.w),
            builderDelegate: PagedChildBuilderDelegate<AnnouncementModel>(
              firstPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (_) => const NoMore(),
              noItemsFoundIndicatorBuilder: (_) => const NoData(),
              itemBuilder: (_, value, __) => _buildItemView(value),
            ),
            separatorBuilder: (_, __) => 15.verticalSpace,
          ),
        ))
      ],
    );
  }

  _buildItemView(AnnouncementModel item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageView(
          src: AppImagePath.mine_message_center_system,
          width: 35.w,
          height: 35.w,
          borderRadius: BorderRadius.circular(17.5.w),
        ),
        10.horizontalSpace,
        Expanded(
          child: AppBgView(
            backgroundColor: COLOR.color_212326,
            radius: 5.w,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                    text: item.name ?? "", color: COLOR.white, fontSize: 14.w),
                RichTextView(
                  text: item.content ?? "",
                  style: TextStyle(color: COLOR.white, fontSize: 12.w),
                  highlightStyle:
                      TextStyle(color: COLOR.color_ff3c4d, fontSize: 12.w),
                  onTap: (text) {
                    if (GetUtils.isURL(text)) {
                      jumpExternalAddress(text, null);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
