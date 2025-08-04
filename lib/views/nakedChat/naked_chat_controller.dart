import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/advertisements/ad_resp_model.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';

class NakedChatController extends GetxController {
  var users = <dynamic>[].obs;

  EasyRefreshController refreshController = EasyRefreshController();
  var page = 1;
  var cityName = "";

  fetchUserList(bool isRefresh) async {
    if (isRefresh) {
      page = 1;
    }
    final resp = await Api.fetchMeetUserListByCityName(cityName, 3, page, 20);
    if (resp != null) {
      if (isRefresh) {
        users.value = getAndInsertAdsIntoUserList(resp);
      } else {
        users.addAll(getAndInsertAdsIntoUserList(resp));
      }
      page++;
    }
  }

  List getAndInsertAdsIntoUserList(List list) {
    final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.MEET_LIST);
    if (ad == null) {
      return list;
    }
    var insertGap = initRuleIntervalNum(AdPlaceNameEnum.MEET_LIST);
    insertGap = insertGap == 0 ? 5 : insertGap;
    final result = insertAdIntoUserList(list, ad, insertGap);
    return result;
  }

  List<dynamic> insertAdIntoUserList<T>(
      List<dynamic> list, AdvertisementInfos? ad, int insertGap) {
    if (insertGap == 0) {
      insertGap = 5;
    }

    List<dynamic> result = [];
    int count = 0;

    for (var a in list) {
      result.add(a);
      count++;
      if (count == insertGap) {
        result.add(ad);
        count = 0;
      }
    }

    return result;
  }

  @override
  void onInit() {
    super.onInit();
    fetchUserList(true);
  }
}
