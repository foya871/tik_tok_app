import 'package:android_dynamic_icon/android_dynamic_icon.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';

import '../../../generate/app_image_path.dart';
import '../../../model/common_image_title_model.dart';

class ChangeIconPageController extends GetxController {
  List<CommonImageTitleModel> logoLists = [];
  final _androidDynamicIconPlugin = AndroidDynamicIcon();
  final List<String> iconActivity = [
    'MainActivity',
    'IconOne',
    'IconTwo',
    'IconThree',
    'IconFour',
  ];

  @override
  void onInit() {
    AndroidDynamicIcon.initialize(classNames: iconActivity);
    super.onInit();
    initDatas();
  }

  void initDatas() {
    initViewData();
  }

  initViewData() {
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_mine_change_icon_1, title: "tiktok"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_mine_change_icon_2, title: "清理文件"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_mine_change_icon_3, title: "天气"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_mine_change_icon_4, title: "安全卫士"));
  }

  changeIcon(int index) async {
    EasyToast.show("正在切换图标，10秒后回到桌面即可看到");
    await _androidDynamicIconPlugin
        .changeIcon(classNames: [iconActivity[index + 1], '']);
  }
}
