import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/routes/routes.dart';

class ComicsCellWidget extends StatelessWidget {
  const ComicsCellWidget(
      {super.key,
      required this.comicsTitle,
      required this.isEnd,
      required this.coverImg,
      required this.isWatched,
      required this.comicsId});

  final String comicsTitle;
  final bool isEnd;
  final String coverImg;
  final bool isWatched;
  final int comicsId;

  Widget _buildIsEnd() {
    return Image.asset(
      isEnd
          ? AppImagePath.icons_ic_comics_end
          : AppImagePath.icons_ic_comics_ing,
      width: 36.w,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Get.toNamed(Routes.comicsDetail, arguments: comicsTitle);
        Get.toComicsDetailByComicsId(comicsId);
      },
      child: Column(
        spacing: 8.w,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4.w),
                child: AspectRatio(
                  aspectRatio: 106 / 140,
                  child: ImageView(src: coverImg),
                ),
              ),
              Positioned(
                left: 0,
                top: 9.w,
                child: _buildIsEnd(),
              ),
              Positioned(
                right: 0.w,
                top: 0.w,
                child: Image.asset(
                  AppImagePath.icons_ic_watched,
                  width: 33.w,
                ),
              )
            ],
          ),
          Text(
            comicsTitle,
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
