import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/mine/share_record_model.dart';
import 'invitation_record_page_controller.dart';

class InvitationRecordPage extends GetView<InvitationRecordPageController> {
  const InvitationRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      appBar: AppBar(
          backgroundColor: COLOR.black,
          shadowColor: Colors.transparent,
          title: const Text('我的推广')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: EasyRefresh(
          controller: controller.refreshController,
          onRefresh: () => controller.getHttpData(isRefresh: true),
          onLoad: () => controller.getHttpData(isRefresh: false),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.verticalSpace,
              Row(
                children: [
                  TextView(
                    text: '我的推广人数：',
                    fontSize: 14.w,
                    color: COLOR.white,
                  ),
                  Obx(() {
                    return TextView(
                      text: '${controller.userService.user.inviteUserNum ?? 0}',
                      fontSize: 15.w,
                      color: COLOR.color_00a2f9,
                    );
                  }),
                ],
              ),
              10.verticalSpace,
              Expanded(
                  child: PagedListView.separated(
                pagingController: controller.pagingControllers,
                builderDelegate: PagedChildBuilderDelegate<ShareRecordModel>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    return _buildItemView(item);
                  },
                ),
                separatorBuilder: (context, index) => 10.verticalSpace,
              )),
            ],
          )),
    );
  }

  _buildItemView(ShareRecordModel item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImageView(
          src: item.logo ?? '',
          width: 50.w,
          height: 50.w,
          borderRadius: BorderRadius.circular(25.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ),
        10.horizontalSpace,
        TextView(
          text: item.nickName ?? '',
          color: COLOR.white,
          fontSize: 15.w,
        ),
        const Spacer(),
        10.horizontalSpace,
        TextView(
          text: Utils.dateFmt(
            item.createdAt ?? "",
            ['yyyy', '.', 'mm', '.', 'dd'],
          ),
          color: COLOR.white,
          fontSize: 12.w,
        ),
      ],
    );
  }
}
