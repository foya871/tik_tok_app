import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:tik_tok_app/utils/logger.dart';

import '../../../http/api/api.dart';
import '../../../model/mine/share_link_model.dart';
import '../../../services/user_service.dart';

class SharePageController extends GetxController {
  final userService = Get.find<UserService>();

  ScreenshotController screenshotController = ScreenshotController();

  var inviteCode = ''.obs;
  var shareUrl = ''.obs;
  var inviteUserNum = 0.obs;

  @override
  void onInit() {
    super.onInit();
    inviteCode.value = userService.user.inviteCode ?? "";
    inviteUserNum.value = userService.user.inviteUserNum ?? 0;
    _getSharedLink();
  }

  Future _getSharedLink() async {
    final result = await Api.getSharedLinkByDynamicId(0);
    logger.d(result);
    if (result is GetShareLinkResp) {
      shareUrl.value = result.url ?? '';
    }
  }
}
