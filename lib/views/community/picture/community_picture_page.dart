import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/picture_cell/picture_cell.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/modules/specials/module.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import 'community_picture_page_controller.dart';

class CommunityPicturePage extends GetView<CommunityPicturePageController> {
  const CommunityPicturePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: CommunityPicturePageController(),
        builder: (_) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return <Widget>[
                  10.verticalSpace.sliver,
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
                    child: const SpecialsModule(),
                  ).sliver,
                  20.verticalSpace.sliver,
                  const Text(
                    "全部写真",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ).marginLeft(14.w).sliver,
                ];
              },
              body: EasyRefresh(
                controller: controller.refreshController,
                onRefresh: controller.loadData,
                child: PagedGridView<int, dynamic>(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10),
                  addAutomaticKeepAlives: true,
                  pagingController: controller.pagingControllers,
                  builderDelegate: PagedChildBuilderDelegate<dynamic>(
                      firstPageProgressIndicatorBuilder: (context) =>
                          const SizedBox.shrink(),
                      newPageProgressIndicatorBuilder: (context) =>
                          const SizedBox.shrink(),
                      noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                      noItemsFoundIndicatorBuilder: (context) => const NoData(),
                      itemBuilder: (context, item, index) {
                        if (item is AdvertisementInfos) {
                          return _buildAd(item);
                        }
                        return PictureCell(picture: item);
                      }),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 3.w,
                      mainAxisSpacing: 12.w,
                      crossAxisCount: 3,
                      childAspectRatio: 109 / 168),
                ),
              ),
            ),
          );
        });
  }

  Widget _buildAd(AdvertisementInfos? ad) {
    return AspectRatio(
        aspectRatio: 109 / 168,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Stack(
              children: [
                Positioned.fill(
                    child: ImageView(
                  src: ad?.adImage ?? '',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(8.r),
                )),
                Positioned(
                    right: 5.w,
                    bottom: 5.w,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
                      decoration: BoxDecoration(
                          color: const Color.fromRGBO(0, 0, 0, 0.7),
                          borderRadius: BorderRadius.circular(2.w)),
                      child: Text(
                        '广告',
                        style: TextStyle(color: Colors.white, fontSize: 10.w),
                      ),
                    ))
              ],
            )),
            Container(
              margin: EdgeInsets.only(top: 6.h),
              child: Text(
                ad?.adName ?? "",
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 13.w,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        )).onOpaqueTap(() => kAdjump(ad, ad?.adId));
  }
}
