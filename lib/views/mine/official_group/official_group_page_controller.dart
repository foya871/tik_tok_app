import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/mine/official_group_model.dart';
import 'package:tik_tok_app/model/mine/permanent_address_model.dart';

class OfficialGroupController extends GetxController {
  ///交流群
  RxList<OfficialGroupModel> officialGroup = <OfficialGroupModel>[].obs;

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
