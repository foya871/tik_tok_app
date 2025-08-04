import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/diolog/dialog.dart';
import '../../../services/storage_service.dart';
import '../../../utils/m3u8_download/m3u8_download_record.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class MyCachePageController extends GetxController {
  final PagingController<int, M3u8DownloadRecord> pagingVideoController =
      PagingController(firstPageKey: 1);

  @override
  void onReady() {
    super.onReady();
    final records = M3u8DownloadManager.allRecordsByCreatedAtDesc.toList();
    pagingVideoController.appendLastPage(records);
  }

  void clearAll() {
    final items = pagingVideoController.itemList ?? [];
    if (items.isEmpty) return;
    showAlertDialog(Get.context!,
        title: '温馨提示',
        message: '确定要删除所有的缓存记录吗？',
        rightText: '删除', onRightButton: () {
      Get.find<StorageService>().deleteAllDownloadRcs();
      pagingVideoController.refresh();
    });
  }
}
