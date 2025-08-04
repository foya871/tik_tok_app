import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/community/community_model.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/utils.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;
  var pictures = <String>[];
  var allImages = <String>[];
  var video = CommunityVideoModel.fromJson({});
  var hasVideo = false;

  void setPicture() {
    if (model.contents != null) {
      for (final content in model.contents!) {
        switch (content.type!) {
          case 1:
            final images = content.images ?? [];
            for (final img in images) {
              pictures.add(img);
              allImages.add(img);
            }
            break;

          case 2:
            if (content.video != null) {
              hasVideo = true;
              video = content.video!;
              allImages.insert(0, video.cover);
            }
            break;
        }
      }
    }
  }

  void _jump2VideoPlay() {
    Get.toComonVideoPlay(url: video.playPath);
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    return allImages.isEmpty
        ? const SizedBox.shrink()
        : allImages.length == 1
            ? (hasVideo == true
                ? ((video.width ?? 0) >= (video.height ?? 0))
                    ? Stack(
                        children: <Widget>[
                          ImageView(
                            src: allImages[0],
                            width: double.infinity,
                            height: 180.w,
                            borderRadius: BorderRadius.circular(1.w),
                          ),
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Image.asset(
                                AppImagePath.community_video_play,
                                width: 40.w,
                                height: 32.w,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              height: 38.w,
                              alignment: Alignment.centerLeft,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      AppImagePath.icons_ic_gradient),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Text(
                                Utils.secondsToTime(video.playTime ?? 0),
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 13.w,
                                ),
                              ).marginOnly(left: 8.w),
                            ),
                          ),
                        ],
                      )
                        .marginOnly(left: 14.w, top: 10.w, right: 14.w)
                        .onTap(_jump2VideoPlay)
                    : Stack(
                        children: <Widget>[
                          ImageView(
                            src: allImages[0],
                            width: 160,
                            height: 200.w,
                            borderRadius: BorderRadius.circular(1.w),
                          ),
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Image.asset(
                                AppImagePath.community_video_play,
                                width: 40.w,
                                height: 32.w,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              height: 38.w,
                              alignment: Alignment.centerLeft,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      AppImagePath.icons_ic_gradient),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Text(
                                Utils.secondsToTime(video.playTime ?? 0),
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 13.w,
                                ),
                              ).marginOnly(left: 8.w),
                            ),
                          ),
                        ],
                      )
                        .marginOnly(left: 14.w, top: 10.w, right: 14.w)
                        .onTap(_jump2VideoPlay)
                : ImageView(
                    src: allImages[0],
                    width: double.infinity,
                    height: 180.w,
                    borderRadius: BorderRadius.circular(1.w),
                  )
                    .marginOnly(left: 14.w, top: 10.w, right: 14.w)
                    .onOpaqueTap(() {
                    Get.toImageViewer(pictures);
                  }))
            : allImages.length == 2
                ? Wrap(
                        spacing: 6.w,
                        children: allImages.asMap().entries.map((e) {
                          return Stack(
                            children: <Widget>[
                              ImageView(
                                src: e.value,
                                width: 163.w,
                                height: 110.w,
                                borderRadius: Styles.borderRadius.m,
                              ),
                              if (e.key == 0 && hasVideo)
                                Positioned(
                                  top: 0,
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Image.asset(
                                      AppImagePath.community_video_play,
                                      width: 40.w,
                                      height: 32.w,
                                    ),
                                  ),
                                ),
                              if (e.key == 0 && hasVideo)
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    height: 38.w,
                                    alignment: Alignment.centerLeft,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            AppImagePath.icons_ic_gradient),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    child: Text(
                                      Utils.secondsToTime(video.playTime ?? 0),
                                      style: TextStyle(
                                        color: COLOR.white,
                                        fontSize: 13.w,
                                      ),
                                    ).marginOnly(left: 8.w),
                                  ),
                                ),
                            ],
                          ).onOpaqueTap(() {
                            if (e.key == 0) {
                              if (hasVideo) {
                                _jump2VideoPlay.call();
                              } else {
                                Get.toImageViewer(pictures);
                              }
                            } else {
                              Get.toImageViewer(pictures);
                            }
                          });
                        }).toList())
                    .marginOnly(left: 14.w, top: 10.w, right: 14.w)
                : Wrap(
                        spacing: 4.w,
                        runSpacing: 4.w,
                        children: allImages.asMap().entries.map((e) {
                          return Stack(
                            children: <Widget>[
                              ImageView(
                                src: e.value,
                                width: 108.w,
                                height: 110.w,
                                borderRadius: Styles.borderRadius.m,
                              ),
                              if (e.key == 0 && hasVideo)
                                Positioned(
                                  top: 0,
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Image.asset(
                                      AppImagePath.community_video_play,
                                      width: 40.w,
                                      height: 32.w,
                                    ),
                                  ),
                                ),
                              if (e.key == 0 && hasVideo)
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    height: 38.w,
                                    alignment: Alignment.centerLeft,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            AppImagePath.icons_ic_gradient),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    child: Text(
                                      Utils.secondsToTime(video.playTime ?? 0),
                                      style: TextStyle(
                                        color: COLOR.white,
                                        fontSize: 13.w,
                                      ),
                                    ).marginOnly(left: 8.w),
                                  ),
                                ),
                            ],
                          ).onOpaqueTap(() {
                            if (e.key == 0) {
                              if (hasVideo) {
                                _jump2VideoPlay.call();
                              } else {
                                Get.toImageViewer(pictures);
                              }
                            } else {
                              Get.toImageViewer(pictures);
                            }
                          });
                        }).toList())
                    .marginOnly(left: 14.w, top: 10.w, right: 14.w);
  }
}
