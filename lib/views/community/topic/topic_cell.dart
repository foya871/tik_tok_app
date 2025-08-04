import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

class TopicCell extends StatelessWidget {
  const TopicCell({
    super.key,
    required this.model,
  });

  final CommunityTopicModel model;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        ImageView(
          src: model.logo ?? '',
          width: 60.w,
          height: 60.w,
          borderRadius: BorderRadius.circular(6.w),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                model.name ?? '',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: <Widget>[
                  Text(
                    '${Utils.numFmt(model.postNum ?? 0)}作品',
                    style: TextStyle(
                      color: COLOR.white_80,
                      fontSize: 12.w,
                    ),
                  ),
                  Text(
                    '${Utils.numFmt(model.fakeWatchTimes ?? 0)}人浏览',
                    style: TextStyle(
                      color: COLOR.white_80,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(left: 8.w),
                ],
              ).marginOnly(top: 5.w),
            ],
          ).marginOnly(left: 10.w),
        ),
      ],
    ).marginOnly(left: 14.w, right: 14.w, bottom: 8.w).onOpaqueTap(() {
      Get.toTopicDetail(topicId: model.id ?? '');
    });
  }
}
