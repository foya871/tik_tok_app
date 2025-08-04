import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/mine/official_group_model.dart';
import 'package:tik_tok_app/model/mine/permanent_address_model.dart';

class MyMicroStampPageController extends GetxController {
  ///交流群
  RxList<OfficialGroupModel> officialGroup = <OfficialGroupModel>[].obs;

  RxList<StampDataBean> stampDataBeans = <StampDataBean>[
    StampDataBean(path: AppImagePath.mine_mine_head_icon1),
    StampDataBean(path: AppImagePath.mine_mine_head_icon2),
    StampDataBean(path: AppImagePath.mine_mine_head_icon3),
    StampDataBean(path: AppImagePath.mine_mine_head_icon4),
    StampDataBean(path: AppImagePath.mine_mine_head_icon5),
    StampDataBean(path: AppImagePath.mine_mine_head_icon6),
    StampDataBean(path: AppImagePath.mine_mine_head_icon7),
    StampDataBean(path: AppImagePath.mine_mine_head_icon8),
  ].obs;

  ///商务合作

  ///永久网址
  RxList<PermanentAddressModel> permanentAddress =
      <PermanentAddressModel>[].obs;

  @override
  void onReady() {
    super.onReady();
    getOfficialGroup();
    getPermanentAddress();
  }

  getOfficialGroup() {
    Api.getOfficialGroup().then((response) {
      if (response.isNotEmpty) {
        for (var element in response) {
          officialGroup.add(element);
        }
      }
    });
  }

  getPermanentAddress() {
    Api.getPermanentAddress().then((response) {
      if (response.isNotEmpty) {
        permanentAddress.assignAll(response);
      }
    });
  }
}

class StampDataBean {
  String? path;
  StampDataBean({this.path});
}
