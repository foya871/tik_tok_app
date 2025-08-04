import 'dart:async';
import 'package:get/get.dart';
import '../http/api/api.dart';
import '../utils/logger.dart';
import 'user_service.dart';

class AppService extends GetxService {
  String? androidLandURL;
  final networkInitCompleter = Completer<String?>();

  // 短视频页面是否展示广告，全局生效，直至重启
  final _shortShowAd = true.obs;

  void hideShortAd() => _shortShowAd.value = false;
  bool get shortShowAd => !Get.find<UserService>().isVIP && _shortShowAd.value;

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      // _updateClassifyTabs(),
      // updateDeducts(),
      getSharedLink(),
    ]).then((_) {
      networkInitCompleter.complete(null);
    }).onError((err, stack) {
      networkInitCompleter.complete('初始化失败');
    });
    return networkInitCompleter.future;
  }

  ///作为安卓更新用的
  Future getSharedLink() async {
    // try {
    //   final result = await Api.getShareLink();
    //   androidLandURL = result?.url ?? '';
    // } catch (e) {
    //   logger.d('$e');
    // }
  }
}
