import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/safe_state.dart';
import '../../../services/storage_service.dart';
import '../../../utils/enum.dart';
import '../short_video_player/short_video_player_page.dart';
import 'dou_yin_list_page.dart';

Widget _latestListModeBuilder(BuildContext context) =>
    const DouYinListPage.latest();
Widget _latestShortModeBuilder(BuildContext context) =>
    const ShortVideoPlayerPage.remote(loadType: VideoListLoadTypeEnum.latest);
Widget _hottestListModeBuilder(BuildContext context) =>
    const DouYinListPage.hottest();
Widget _hottestShortModeBuilder(BuildContext context) =>
    const ShortVideoPlayerPage.remote(loadType: VideoListLoadTypeEnum.hottest);

class DouYinListPageModeContainer extends StatefulWidget {
  final WidgetBuilder listModeBuilder;
  final WidgetBuilder shortModelBuilder;

  const DouYinListPageModeContainer.latest({super.key})
      : listModeBuilder = _latestListModeBuilder,
        shortModelBuilder = _latestShortModeBuilder;

  const DouYinListPageModeContainer.hottest({super.key})
      : listModeBuilder = _hottestListModeBuilder,
        shortModelBuilder = _hottestShortModeBuilder;

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<DouYinListPageModeContainer> {
  final storageService = Get.find<StorageService>();

  StorageService get _storageService => Get.find<StorageService>();

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable:
            _storageService.listenable([StorageKey.shortSettingListMode]),
        builder: (context, box, child) {
          final listMode = _storageService.shortSettingListMode;
          if (listMode) {
            return widget.listModeBuilder(context);
          } else {
            return widget.shortModelBuilder(context);
          }
        },
      );
}
