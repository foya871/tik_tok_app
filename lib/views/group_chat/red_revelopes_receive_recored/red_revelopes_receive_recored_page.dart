import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/model/chat/red_envelopes_record_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/group_chat/red_revelopes_receive_recored/red_revelopes_receive_recored_controller.dart';

class RedRevelopesReceiveRecoredPage
    extends GetView<RedRevelopesReceiveRecoredController> {
  const RedRevelopesReceiveRecoredPage({super.key});

  String awardContent(RedEnvelopesRecordModel record) {
    return "+ ${record.awardNum}${record.redEnvelopeType == 2 ? "天" : ""}${record.redEnvelopeType == 1 ? "金币" : "会员"} ";
  }

  _buildItemView(RedEnvelopesRecordModel record) {
    return AppBgView(
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(6.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          ImageView(
            src: record.logo ?? "",
            width: 36.w,
            height: 36.w,
            borderRadius: BorderRadius.circular(36.w / 2),
          ),
          10.horizontalSpace,
          Column(
            children: [
              TextView(
                text: record.nickName ?? "",
                color: Colors.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
              TextView(
                text: record.redEnvelopeType == 1 ? "领取金币红包" : "领取会员红包",
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 11.w,
              ),
            ],
          ),
          const Spacer(),
          Column(
            children: [
              TextView(
                text: awardContent(record),
                color: Colors.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
              ),
              TextView(
                text: Utils.dateFmtWith(record.createdAt ?? ""),
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 11.w,
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        title: const TextView(text: "领取红包记录"),
        backgroundColor: COLOR.color_161824,
        bottom: PreferredSize(
          preferredSize: const Size(0, 0),
          child: Divider(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
      ),
      body: Obx(() => controller.records.isEmpty
          ? const NoData()
          : EasyRefresh(
              onRefresh: () => controller.fetchRecords(true),
              onLoad: () => controller.fetchRecords(false),
              child: ListView.separated(
                  itemBuilder: (context, index) {
                    return _buildItemView(controller.records[index]);
                  },
                  separatorBuilder: (context, index) {
                    return 9.w.verticalSpace;
                  },
                  itemCount: controller.records.length))),
    );
  }
}
