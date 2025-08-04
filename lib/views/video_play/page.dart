/*
 * @Author: wangdazhuang
 * @Date: 2025-03-13 19:57:34
 * @LastEditTime: 2025-03-14 13:43:41
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/views/video_play/page.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/modules/video_comment_module/video_comment_module.dart';
import 'package:tik_tok_app/services/user_service.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/video_play/widgets/action_like_widget.dart';

import 'controller.dart';
import 'widgets/action_cdn_line_change_widget.dart';
import 'widgets/action_report_entry_widget.dart';
import 'widgets/action_share_widget.dart';
import 'widgets/back.dart';
import 'player/player.dart';
import 'player/player_loading.dart';
import 'widgets/banner_ad.dart';
import 'widgets/change_line_widget.dart';
import 'widgets/guess_video_header.dart';
import 'widgets/guess_video_widget.dart';
import 'widgets/paused_ad.dart';
import 'widgets/title_widget.dart';
import 'widgets/watch_num_widget.dart';

class FixedWidthTabIndicator extends Decoration {
  final double width;
  final Color color;
  final double thickness;

  const FixedWidthTabIndicator({
    required this.width,
    required this.color,
    this.thickness = 2.0,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _FixedWidthPainter(
      width: width,
      color: color,
      thickness: thickness,
    );
  }
}

class _FixedWidthPainter extends BoxPainter {
  final double width;
  final Color color;
  final double thickness;

  _FixedWidthPainter({
    required this.width,
    required this.color,
    required this.thickness,
  });

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = offset & configuration.size!;
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final indicatorWidth = width;
    final left = rect.left + (rect.width - indicatorWidth) / 2;
    // final right = left + indicatorWidth;

    canvas.drawRect(
      Rect.fromLTWH(left, rect.bottom - thickness, indicatorWidth, thickness),
      paint,
    );
  }
}

class VideoPlayByVideoIdPage extends StatefulWidget {
  VideoPlayByVideoIdPage({super.key, required this.videoId})
      : controllerTag = Utils.generateVideoPlayControllerTag(videoId);

  final int videoId;
  final String controllerTag;

  @override
  State<VideoPlayByVideoIdPage> createState() => _VideoPlayByVideoIdPageState();
}

class _VideoPlayByVideoIdPageState extends State<VideoPlayByVideoIdPage> {
  late final VideoPlayByVideoIdController controller;

  double aspectRatio16vs9 = 16 / 9;

  double get heightInAspectRatio16vs9 => Get.width / aspectRatio16vs9;

  @override
  void initState() {
    controller = Get.find(tag: widget.controllerTag);
    super.initState();
  }

  void _showChangeLineDialog() {
    SmartDialog.show(
        alignment: Alignment.bottomCenter,
        tag: controller.changeLineDialogTag,
        builder: (_) {
          return ChangeLineWidget(
            controllerTag: widget.controllerTag,
            videoId: widget.videoId,
            onClose: controller.closeChangeLineDialog,
          );
        });
  }

  // Widget _cantWatchIsNotUpdateSelfTipWidget() {
  //   return Container(
  //     padding: EdgeInsets.symmetric(
  //       horizontal: 10.w,
  //       vertical: 4.w,
  //     ),
  //     decoration: BoxDecoration(
  //       color: const Color(0xffffc33c).withValues(alpha: 0.6),
  //       borderRadius: BorderRadius.only(
  //         topLeft: Radius.circular(15.w),
  //         bottomLeft: Radius.circular(15.w),
  //       ),
  //     ),
  //     child: GetBuilder<VideoPlayByVideoIdController>(
  //       tag: widget.controllerTag,
  //       init: controller,
  //       builder: (_) {
  //         if (_.videoDetail?.canWatch == true) return const SizedBox.shrink();
  //         return Text(
  //           "${_.videoDetail?.price}金币购买",
  //           style: TextStyle(
  //             fontSize: 15.sp,
  //             color: Colors.white,
  //             fontWeight: FontWeight.w500,
  //           ),
  //         ).onTap(() {
  //           _.buyVideo();
  //         });
  //       },
  //     ),
  //   );
  // }

  Widget _buildTryWatchEndTipWidget() {
    return Container(
      color: Colors.black.withValues(alpha: 0.7),
      // color: Colors.red.withValues(alpha: 0.7),

      child: Column(
        children: [
          const Row(
            children: [
              PlayerBackButton(),
            ],
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  '试看结束',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                  ),
                ),
                GetBuilder<VideoPlayByVideoIdController>(
                  tag: widget.controllerTag,
                  init: controller,
                  builder: (_) {
                    return Text(
                      '${_.videoDetail?.price}金币购买, 剩余可用金币: ${Get.find<UserService>().assets.gold}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                      ),
                    );
                  },
                ),
                GetBuilder<VideoPlayByVideoIdController>(
                  tag: widget.controllerTag,
                  init: controller,
                  initState: (_) {},
                  builder: (_) {
                    return TextButton(
                        onPressed: _.buyVideo,
                        style: ButtonStyle(
                          padding: WidgetStateProperty.all(EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 4.w)),
                          backgroundColor: WidgetStateProperty.all(
                            const Color(0xffffc33c),
                          ),
                        ),
                        child: Text(
                          "立即购买",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500),
                        ));
                  },
                ),
              ],
            ),
          ),
          SizedBox(
            height: 30.w,
          )
        ],
      ),
    );
  }

  List<Widget> _headerNestedScrollViewSliverBuilder(
      BuildContext context, bool innerBoxScrolled) {
    return [
      SliverPersistentHeader(
        pinned: true,
        floating: true,
        delegate: PlayerSliverPersistentHeaderDelegate(
          player: GetBuilder<VideoPlayByVideoIdController>(
            tag: widget.controllerTag,
            init: controller,
            builder: (_) {
              return Stack(
                children: [
                  if (_.videoPlayFullUrl.isNotEmpty)
                    VideoPlayer(
                      key: Key(
                          "${widget.videoId.toString()}${_.videoPlayFullUrl}${_.videoDetail?.width}${_.videoDetail?.height}"),
                      videoId: widget.videoId,
                      videoUrl: _.videoPlayFullUrl,
                      width: _.videoDetail?.width ?? 0,
                      height: _.videoDetail?.height ?? 0,
                    ),
                  // if (_.canWatch == false)
                  //   Positioned(
                  //     top: 3.h,
                  //     right: 0,
                  //     child: _cantWatchIsNotUpdateSelfTipWidget(),
                  //   ),
                  if (_.tryWatchEnd)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _buildTryWatchEndTipWidget(),
                    ),
                  if (_.isRenderPauseAd && _.pausedAd.isNotEmpty)
                    Positioned(
                        top: 10.h,
                        left: 30.w,
                        right: 30.w,
                        bottom: 20.h,
                        child: SizedBox(
                          width: double.infinity,
                          height: double.infinity,
                          // color: Colors.red,
                          child: Column(
                            children: [
                              Container(
                                alignment: Alignment.centerRight,
                                width: double.infinity,
                                child: GestureDetector(
                                  onTap: () {
                                    // _.closePauseAd();
                                    _.updateIsRenderPauseAd();
                                  },
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const Expanded(child: PausedAd()),
                            ],
                          ),
                        )),
                ],
              );
            },
          ),
          maxExtentHeight: heightInAspectRatio16vs9,
          minExtentHeight: heightInAspectRatio16vs9,
        ),
      ),
      //   SliverPersistentHeader(
      //             pinned: true,
      //     floating: true,
      //               maxExtentHeight: 46,
      //       minExtentHeight: 46,
      // delegate: PlayerSliverPersistentHeaderDelegate(),
      //   ),
      SliverToBoxAdapter(
        child: Row(
          children: [
            Expanded(
                child: TabBar(
                    indicatorColor: Colors.white,
                    unselectedLabelStyle: TextStyle(
                      fontSize: 17.w,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    labelStyle: TextStyle(
                      fontSize: 17.w,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    isScrollable: true,
                    indicator: BoxDecoration(
                      color: const Color(0xfff50b4c),
                      borderRadius: BorderRadius.circular(4.w),
                    ),
                    indicatorPadding: EdgeInsets.only(
                        left: 10.w, right: 10.w, bottom: 0, top: 44),
                    dividerHeight: 0,
                    tabAlignment: TabAlignment.start,
                    tabs: controller.tabs.map((e) => Tab(text: e)).toList())),
            SizedBox(
              width: 50.w,
            ),
            const ActionReportEntryWidget(),
            SizedBox(
              width: 30.w,
            ),
            ActionCdnLineChangeWidget(
              controllerTag: widget.controllerTag,
              videoId: widget.videoId,
              onShowChangeLineDialog: _showChangeLineDialog,
            )
          ],
        ),
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: GetBuilder<VideoPlayByVideoIdController>(
        tag: widget.controllerTag,
        init: controller,
        builder: (_) {
          if (_.videoDetail != null) {
            return DefaultTabController(
              length: _.tabs.length,
              child: NestedScrollView(
                  floatHeaderSlivers: true,
                  headerSliverBuilder: _headerNestedScrollViewSliverBuilder,
                  body: TabBarView(children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 10.w,
                        ),
                        TitleWidget(title: "${_.videoDetail?.title}"),
                        SizedBox(
                          height: 16.w,
                        ),
                        const BannerAd(),
                        SizedBox(
                          height: 10.w,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              WatchNumWidget(
                                  watchNum: _.videoDetail?.fakeWatchNum ?? 0),
                              ActionLikeWidget(
                                controllerTag: widget.controllerTag,
                                videoId: widget.videoId,
                              ),
                              const ActionShareWidget(),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.w,
                        ),
                        const GuessVideoHeader(),
                        SizedBox(
                          height: 10.w,
                        ),
                        Expanded(
                          child: GuessVideoWidget(
                            controllerTag: widget.controllerTag,
                            videoId: widget.videoId,
                          ),
                        )
                      ],
                    ),
                    // Container()
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: VideoCommentModule(videoId: widget.videoId)),
                  ])
                  // body: Column(
                  //   children: [
                  //     CreateTimeWidget(
                  //       createdAt: _.videoDetail?.createdAt?.toString() ?? '',
                  //     ),
                  //     const BannerAd(),
                  //     const GuessVideoHeader(),
                  //     SizedBox(height: 10.w),
                  //     Expanded(
                  //         child: GuessVideoWidget(
                  //       controllerTag: widget.controllerTag,
                  //       videoId: widget.videoId,
                  //     )),
                  //   ],
                  // ),
                  ),
            );
          }
          return const Center(child: PlayerLoading());
        },
      )),
    );
  }
}
