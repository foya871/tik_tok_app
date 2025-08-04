import 'package:tik_tok_app/components/general_video_cell/general_video_cell.dart';
import 'package:tik_tok_app/model/video_station_cell_model/video_station_cell_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';

import '../../model/video_base_model.dart';

double _cellMargin = 14.w;

class VideoStationCell extends StatelessWidget {
  const VideoStationCell({super.key, required this.station});
  final VideoStationCellModel station;

//   stationVideoType	integer($int32)
// 频道类型，区分长短视频: 1-长 2-短

// type	integer($int32)
// 频道类型：1-一大四小，2-2列宫格，3-横排滑动，4-3列宫格

  void _jump2VideoStationMore() {
    Get.toVideoStationMore(
        stationId: station.stationId ?? 0,
        stationName: station.stationName ?? '',
        stationVideoMark: station.stationVideoType ?? 0);
  }

  Widget _buildType11() {
    return LayoutGrid(
      // 定义列宽：两列各 1fr
      columnSizes: [1.fr, 1.fr],
      // 定义行高：1fr 和 auto
      rowSizes: List.filled((station.avVideoList!.length / 2).ceil(), auto),
      // 间隙设置
      columnGap: 8.w, // 等价于 column-gap: 2vmin（需自行换算）
      rowGap: 12.w, // 等价于 row-gap: 2vmin
      children: List.generate(station.avVideoList!.length, (index) {
        final video = station.avVideoList![index];
        final child = GeneralVideoCell.long(
          coverImageUrl: video.coverImg ?? "",
          title: video.title ?? "",
          playTime: video.playTime ?? 0,
          watchNum: video.watchNum ?? 0,
          videoType: video.videoType ?? 0,
          price: video.price ?? 0,
          videoId: video.videoId ?? 0,
        );

        if (index == 0) {
          return child.withGridPlacement(
            columnStart: 0,
            columnSpan: 2,
            rowStart: 0,
            rowSpan: 1,
          );
        }
        return child;
      }).toList(),
    );
  }

  Widget _buildType12() {
    return LayoutGrid(
      // 定义列宽：两列各 1fr
      columnSizes: [1.fr, 1.fr],
      // 定义行高：1fr 和 auto
      rowSizes: List.filled((station.videoList!.length / 2).ceil(), auto),
      // 间隙设置
      columnGap: 8.w, // 等价于 column-gap: 2vmin（需自行换算）
      rowGap: 12.w, // 等价于 row-gap: 2vmin
      children: List.generate(station.videoList!.length, (index) {
        final video = station.videoList![index];
        final child = GeneralVideoCell.short(
          coverImageUrl: video.coverImg ?? "",
          title: video.title ?? "",
          playTime: video.playTime ?? 0,
          watchNum: video.watchNum ?? 0,
          videoType: video.videoType ?? 0,
          price: video.price ?? 0,
          videoId: video.videoId ?? 0,
          onTap: () {
            final items = station.videoList ?? [];
            if (items.isEmpty) return;
            var convertVideos = items
                .map((ele) =>
                    VideoBaseModel.fromJson({"videoId": ele.videoId ?? 0}))
                .toList();
            Get.toShortVideoPlay(convertVideos, initVideoId: video.videoId);
          },
        );

        if (index == 0) {
          return child.withGridPlacement(
            columnStart: 0,
            columnSpan: 2,
            rowStart: 0,
            rowSpan: 1,
          );
        }
        return child;
      }).toList(),
    );
  }

  Widget _buildType21() {
    return LayoutGrid(
      columnSizes: [
        1.fr,
        1.fr,
      ],
      rowSizes:
          List.filled(((station.avVideoList?.length ?? 0) / 2).ceil(), auto),
      columnGap: 5.w,
      rowGap: 12.w,
      children: List.generate(
        station.avVideoList?.length ?? 0,
        (index) => GeneralVideoCell.long(
          coverImageUrl: station.avVideoList?[index].coverImg ?? "",
          title: station.avVideoList?[index].title ?? "",
          playTime: station.avVideoList?[index].playTime ?? 0,
          watchNum: station.avVideoList?[index].watchNum ?? 0,
          videoType: station.avVideoList?[index].videoType ?? 0,
          price: station.avVideoList?[index].price ?? 0,
          videoId: station.avVideoList?[index].videoId ?? 0,
        ),
      ),
    );
  }

  Widget _buildType22() {
    return LayoutGrid(
      columnSizes: [
        1.fr,
        1.fr,
      ],
      rowSizes:
          List.filled(((station.videoList?.length ?? 0) / 2).ceil(), auto),
      columnGap: 5.w,
      rowGap: 12.w,
      children: List.generate(
        station.videoList?.length ?? 0,
        (index) => GeneralVideoCell.short(
          coverImageUrl: station.videoList?[index].coverImg ?? "",
          title: station.videoList?[index].title ?? "",
          playTime: station.videoList?[index].playTime ?? 0,
          watchNum: station.videoList?[index].watchNum ?? 0,
          videoType: station.videoList?[index].videoType ?? 0,
          price: station.videoList?[index].price ?? 0,
          videoId: station.videoList?[index].videoId ?? 0,
          onTap: () {
            final items = station.videoList ?? [];
            if (items.isEmpty) return;
            var convertVideos = items
                .map((ele) =>
                    VideoBaseModel.fromJson({"videoId": ele.videoId ?? 0}))
                .toList();
            Get.toShortVideoPlay(
              convertVideos,
              initVideoId: station.videoList?[index].videoId,
            );
          },
        ),
      ),
    );
  }

  Widget _buildType31() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: _cellMargin),
      child: Row(
        spacing: 6.w,
        children: List.generate(
            station.avVideoList?.length ?? 0,
            (index) => SizedBox(
                  width: 142.w,
                  child: GeneralVideoCell.long(
                    coverImageUrl: station.avVideoList?[index].coverImg ?? "",
                    title: station.avVideoList?[index].title ?? "",
                    playTime: station.avVideoList?[index].playTime ?? 0,
                    watchNum: station.avVideoList?[index].watchNum ?? 0,
                    videoType: station.avVideoList?[index].videoType ?? 0,
                    price: station.avVideoList?[index].price ?? 0,
                    videoId: station.avVideoList?[index].videoId ?? 0,
                  ),
                )),
      ),
    );
  }

  Widget _buildType32() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: _cellMargin),
      child: Row(
        spacing: 6.w,
        children: List.generate(
            station.videoList?.length ?? 0,
            (index) => SizedBox(
                  width: 142.w,
                  child: GeneralVideoCell.short(
                    coverImageUrl: station.videoList?[index].coverImg ?? "",
                    title: station.videoList?[index].title ?? "",
                    playTime: station.videoList?[index].playTime ?? 0,
                    watchNum: station.videoList?[index].watchNum ?? 0,
                    videoType: station.videoList?[index].videoType ?? 0,
                    price: station.videoList?[index].price ?? 0,
                    videoId: station.videoList?[index].videoId ?? 0,
                    onTap: () {
                      final items = station.videoList ?? [];
                      if (items.isEmpty) return;
                      var convertVideos = items
                          .map((ele) => VideoBaseModel.fromJson(
                              {"videoId": ele.videoId ?? 0}))
                          .toList();
                      Get.toShortVideoPlay(
                        convertVideos,
                        initVideoId: station.videoList?[index].videoId,
                      );
                    },
                  ),
                )),
      ),
    );
  }

  Widget _buildType41() {
    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr],
      rowSizes:
          List.filled(((station.avVideoList?.length ?? 0) / 3).ceil(), auto),
      columnGap: 5.w,
      rowGap: 12.w,
      children: List.generate(
        station.avVideoList?.length ?? 0,
        (index) => GeneralVideoCell.long(
          coverImageUrl: station.avVideoList?[index].coverImg ?? "",
          title: station.avVideoList?[index].title ?? "",
          playTime: station.avVideoList?[index].playTime ?? 0,
          watchNum: station.avVideoList?[index].watchNum ?? 0,
          videoType: station.avVideoList?[index].videoType ?? 0,
          price: station.avVideoList?[index].price ?? 0,
          videoId: station.avVideoList?[index].videoId ?? 0,
        ),
      ),
    );
  }

  Widget _buildType42() {
    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr],
      rowSizes:
          List.filled(((station.videoList?.length ?? 0) / 3).ceil(), auto),
      columnGap: 5.w,
      rowGap: 12.w,
      children: List.generate(
        station.videoList?.length ?? 0,
        (index) => GeneralVideoCell.short(
            coverImageUrl: station.videoList?[index].coverImg ?? "",
            title: station.videoList?[index].title ?? "",
            playTime: station.videoList?[index].playTime ?? 0,
            watchNum: station.videoList?[index].watchNum ?? 0,
            videoType: station.videoList?[index].videoType ?? 0,
            price: station.videoList?[index].price ?? 0,
            videoId: station.videoList?[index].videoId ?? 0,
            onTap: () {
              final items = station.videoList ?? [];
              if (items.isEmpty) return;
              var convertVideos = items
                  .map((ele) =>
                      VideoBaseModel.fromJson({"videoId": ele.videoId ?? 0}))
                  .toList();
              Get.toShortVideoPlay(
                convertVideos,
                initVideoId: station.videoList?[index].videoId,
              );
            }),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 14.w,
      children: [
        Expanded(
          child: Text(
            "${station.stationName}",
            style: TextStyle(
              fontSize: 16.sp,
              color: const Color(0xffffffff),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Row(
          children: [
            Text(
              "更多",
              style: TextStyle(
                fontSize: 13.sp,
                color: const Color(0xffffffff).withValues(alpha: 0.6),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.w,
              color: const Color(0xffffffff).withValues(alpha: 0.6),
            )
          ],
        ).onTap(() {
          _jump2VideoStationMore();
        })
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (station.type != 3) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: _cellMargin, vertical: 0.w),
        child: Column(
          spacing: 10.w,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            switch ([station.type, station.stationVideoType]) {
              [1, 1] => _buildType11(),
              [1, 2] => _buildType12(),
              [2, 1] => _buildType21(),
              [2, 2] => _buildType22(),
              [4, 1] => _buildType41(),
              [4, 2] => _buildType42(),
              _ => const SizedBox.shrink(),
            }
          ],
        ),
      );
    }

    return Column(
      spacing: 10.w,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: _cellMargin),
          child: _buildHeader(),
        ),
        switch ([station.type, station.stationVideoType]) {
          [3, 1] => _buildType31(),
          [3, 2] => _buildType32(),
          _ => const SizedBox.shrink(),
        }
      ],
    );
  }
}
