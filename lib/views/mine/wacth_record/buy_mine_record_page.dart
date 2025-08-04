import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';
import 'package:tik_tok_app/views/mine/buy_record/buy_mine_record_page.dart';
import 'package:tik_tok_app/views/mine/buy_record/widget/portray_cell.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_comics_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_community_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_connotation_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_fiction_controllder.dart';
import 'package:tik_tok_app/views/mine/wacth_record/wacth_record_picture_controller.dart';
import 'package:tik_tok_app/views/mine/wacth_record/widget/wacth_record_cell.dart';
import 'package:tik_tok_app/views/mine/wacth_record/widget/wacth_record_cell2.dart';
import 'package:tik_tok_app/views/mine/wacth_record/widget/wacth_record_cell4.dart';
import 'package:tik_tok_app/views/mine/wacth_record/widget/wacth_record_cell6.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/base_refresh/base_refresh_widget.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/model/connotation_model.dart';
import 'package:tik_tok_app/model/fiction_base_model.dart';

class BuyMineRecordPage extends StatelessWidget {
  final String title;

  const BuyMineRecordPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    if (title == "短视频") {
      final controller = Get.find<WacthRecordCommunityController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) =>
                  WacthRecordCell(model: CommunityModel())),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 173 / 30),
        ),
      );
    }
    if (title == "长视频") {
      final controller = Get.find<WacthRecordComicsController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => WacthRecordCell6(
              model: CommunityModel(),
            ),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 1,
              childAspectRatio: 130 / 54),
        ),
      );
    }
    if (title == "合集") {
      final controller = Get.find<WacthRecordFictionController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, FictionBase>(
          padding: EdgeInsets.only(top: 10, left: 4.w, right: 4.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<FictionBase>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => WacthRecordCell2(
                item: PictureCellModel(
                    coverImg: "",
                    title: "易建联大瓜!易建联嫖娼被曝光 1500美金嫖了",
                    imgNum: 12)),
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 140 / 220),
        ),
      );
    }
    if (title == "商品") {
      final controller = Get.find<WacthRecordPictureController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, PictureCellModel>(
          padding: const EdgeInsets.only(top: 10),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<PictureCellModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return WacthRecordCell4(
                  item: PictureCellModel(),
                );
              }),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 140 / 220),
        ),
      );
    }
    if (title == "帖子") {
      final controller = Get.find<WacthRecordConnotationController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, ConnotationModel>(
          padding: EdgeInsets.only(top: 10, left: 4.w, right: 4.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<ConnotationModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => PortrayCell(
                  item: PictureCellModel(
                      coverImg: "", title: "漫画1500美金嫖了", imgNum: 12))),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 140 / 220),
        ),
      );
    }

    return Container();
  }
}
