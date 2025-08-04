import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/sys_partner_model/sys_partner_model.dart';
import 'package:tik_tok_app/model/sys_station_model/sys_station_model.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';

class WelfareStationController extends GetxController {
  final RxList<SysStationModel> stationList = <SysStationModel>[].obs;
  // final RxList<(int, List<SysPartnerModel>)> partnerLists = <(int, List<SysPartnerModel>)>[].obs;
  final RxMap<int, List<SysPartnerModel>> partnerLists =
      <int, List<SysPartnerModel>>{}.obs;

  final domain = ''.obs;

  @override
  void onInit() {
    getPartnerStation();
    getDomain();
    super.onInit();
  }

  void getPartnerStation() async {
    final resp = await httpInstance.get(
      url: "sys/station/list",
      queryMap: {"type": 1},
      complete: SysStationModel.fromJson,
    );

    if (resp is List<SysStationModel>) {
      if (resp.isNotEmpty) {
        stationList.value = resp;
      }
    }
  }

  Future<List<SysPartnerModel>> getPartnerList(int stationId) async {
    return await httpInstance.get(
      url: "sys/partner/list",
      queryMap: {"stationId": stationId},
      complete: SysPartnerModel.fromJson,
    );
  }

  void report({required String id, required String link}) {
    httpInstance.post(
      url: "sys/partner/click/report",
      body: {"id": id},
    );
    jumpExternalAddress(link, null);
  }

  void getDomain() async {
    final resp = await httpInstance.get(
      url: "sys/siteDomain",
    );

    final data = resp['data'];

    if (data is Map && data.containsKey('domain') && data['domain'] != null) {
      domain.value = data['domain'];
    }
  }

  // fetchPartnerList(int stationId) async {
  //   var result = await SignInRepositoryImpl().fetchPartnerList(stationId, 1);
  //   partners[stationId] = result;
  // }
}
