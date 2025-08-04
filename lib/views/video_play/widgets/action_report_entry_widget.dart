import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';

class ActionReportEntryWidget extends StatelessWidget {
  const ActionReportEntryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Get.toNamed(Routes.reportEntry);
        Get.toNamed(Routes.feedback);
      },
      child: Image.asset(AppImagePath.icons_ic_play_page_report_entry,
          width: 46.w),
    );
  }
}
