import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/mine/official_group_model.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import 'official_group_page_controller.dart';

class OfficialGroupPage extends GetView<OfficialGroupController> {
  const OfficialGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "官方粉丝群",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Image.asset(
          AppImagePath.mine_img_official_group_tip,
          height: 54.w,
          width: double.infinity,
          fit: BoxFit.fill,
        ).marginHorizontal(22.w).marginVertical(30.w),
        Expanded(
          child: Obx(
            () => ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              itemCount: controller.officialGroup.length,
              itemBuilder: (context, index) {
                OfficialGroupModel item = controller.officialGroup[index];
                return Container(
                  width: double.infinity,
                  height: 62.w,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: COLOR.color_232639,
                    borderRadius: BorderRadius.circular(5.w),
                  ),
                  alignment: Alignment.centerLeft,
                  child: Flex(
                    direction: Axis.horizontal,
                    children: [
                      ImageView(
                        src: item.groupType == 6
                            ? AppImagePath.mine_join_tj
                            : AppImagePath.mine_join_tg,
                        width: 42.w,
                        height: 42.w,
                        borderRadius: BorderRadius.circular(6.w),
                      ),
                      Text(
                        item.name ?? "",
                        style: TextStyle(
                            fontSize: 14.w,
                            color: Colors.white,
                            fontWeight: FontWeight.w400),
                      ).marginLeft(10.w),
                      const Expanded(child: SizedBox.shrink()),
                      Container(
                        width: 62.w,
                        height: 28.w,
                        alignment: Alignment.centerRight,
                        decoration: BoxDecoration(
                            color: COLOR.color_f50d4b,
                            borderRadius: BorderRadius.circular(2.w)),
                        child: Center(
                          child: TextView(
                            text: "加入",
                            color: COLOR.white,
                            fontSize: 13.w,
                          ),
                        ),
                      ).onOpaqueTap(
                          () => jumpExternalAddress(item.link ?? "", null))
                    ],
                  ),
                ).marginBottom(19.w);
              },
            ),
          ),
        ),
      ],
    );
  }
}
