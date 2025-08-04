import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/routes/routes.dart';

class FictionCellWidget extends StatelessWidget {
  const FictionCellWidget(
      {super.key,
      required this.fictionTitle,
      required this.coverImg,
      required this.fictionId,
      required this.chapterId});

  final String fictionTitle;
  final String coverImg;
  final int fictionId;
  final int chapterId;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toFictionChapterReadByChapterId(fictionId: fictionId, chapterId: 0);
        // Get.toFictionChapterReadByChapterId(fictionId: 1, chapterId: 0);
      },
      child: Column(
        spacing: 8.w,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4.w),
            child: AspectRatio(
              aspectRatio: 106 / 140,
              child: ImageView(src: coverImg),
            ),
          ),
          Text(
            fictionTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.left,
            style: TextStyle(
                fontSize: 12.w, color: Colors.white, letterSpacing: 0.38.w),
          )
        ],
      ),
    );
  }
}
