/*
 * @Author: wdz
 * @Date: 2025-05-26 14:57:33
 * @LastEditTime: 2025-06-19 15:25:10
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /tik_tok_app/lib/components/announcement/open_screen_ads.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/model/advertisements/open_ads_model.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../generate/app_image_path.dart';
import '../../http/service/api_service.dart';
import '../../utils/ad_jump.dart';
import '../image_view.dart';

class OpenScreenAds extends StatelessWidget {
  final List<AdList> models;
  final VoidCallback? dismiss;
  const OpenScreenAds({
    super.key,
    required this.models,
    this.dismiss,
  });

  void _reportAdPartener(
      {required String id, required String link, bool isInner = false}) {
    httpInstance.post(
      url: "sys/partner/click/report",
      body: {"id": id},
    );
    if (isInner) {
      jumpInternalAddress(link);
    } else {
      jumpExternalAddress(link, null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gap = 5.w;
    final itemW = (334.w - 40.w - gap * 3) / 4.0;
    return SizedBox(
        width: 334.w,
        height: 651.w,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: EdgeInsets.only(top: 125.w, bottom: 12.w),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImagePath.ann_open_ads_bg),
                    fit: BoxFit.fill,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: models.map((v) {
                      return SizedBox(
                        width: itemW,
                        child: Column(
                          children: [
                            ImageView(
                                width: itemW,
                                height: itemW,
                                src: v.icon ?? '',
                                borderRadius: BorderRadius.circular(5.w)),
                            4.verticalSpaceFromWidth,
                            Text(
                              '${v.name}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 13.w),
                            )
                          ],
                        ).onOpaqueTap(() {
                          _reportAdPartener(id: v.id ?? '', link: v.link ?? '');
                        }),
                      );
                    }).toList(),
                  ).paddingHorizontal(20.w),
                ),
              ),
            ),
            Positioned(
              right: 15.w,
              top: 40.w,
              child: Image.asset(AppImagePath.ann_cancel,
                      width: 29.w, height: 29.w)
                  .onTap(dismiss),
            )
          ],
        ));
  }
}
