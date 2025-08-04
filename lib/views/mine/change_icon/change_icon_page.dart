import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/text_view.dart';
import '../../../model/common_image_title_model.dart';
import '../../../utils/color.dart';
import 'change_icon_page_controller.dart';

class ChangeIconPage extends GetView<ChangeIconPageController> {
  const ChangeIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        backgroundColor: COLOR.color_161824,
        title: TextView(
          text: "替换桌面图标",
          textAlign: TextAlign.center,
          fontSize: 17.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        const Divider(
          color: COLOR.white_30,
          thickness: 1,
        ),
        Expanded(
          child: GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 16.w),
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 0,
              mainAxisSpacing: 20,
              childAspectRatio: 60 / 88,
            ),
            itemCount: controller.logoLists.length,
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () => controller.changeIcon(index),
                child: _buildIconView(controller.logoLists[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  _buildIconView(CommonImageTitleModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          model.imagePath ?? "",
          width: 60.w,
          height: 60.w,
        ),
        SizedBox(height: 6.w),
        TextView(
          text: model.title ?? "",
          fontSize: 12.w,
          color: COLOR.white,
        ),
      ],
    );
  }
}
