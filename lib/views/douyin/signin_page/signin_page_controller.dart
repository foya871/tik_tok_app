import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/signin/prize_Model.dart';

import '../../../model/signin/dailyfit_model.dart';
import '../../../model/signin/signin_model.dart';
import '../../../services/user_service.dart';

class SigninPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  final SigninModel signinModel = SigninModel();

  var signin = SigninModel.fromJson({}).obs;

  final checkinList = <SigninModel>[].obs;

  final prizeList = <PrizeModel>[].obs;
  final dailyFitList = <DailyFitModel>[].obs;
  late TabController tabController;
  var tabIndex = 0.obs;
  List<Tab> tabs = const [
    Tab(text: "福利任务"),
    Tab(text: "福利兑换"),
  ];
  @override
  void onInit() {
    super.onInit();
    getSignin();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        tabIndex.value = tabController.index;
      }
    });
  }

  @override
  void onReady() {
    super.onReady();

    getPrizeRedemptionItems();
    getDailyFitList();
  }

  ///签到信息
  Future<void> getSignin() async {
    final response = await Api.getCheckinList();
    signin.value = response;
    await userService.updateAPIUserInfo();
    update();
  }

  ///福利兑换
  Future<void> getPrizeRedemptionItems() async {
    final response = await Api.getPrizeRedemptionItems();
    prizeList.value = response;
    update();
  }

  ///每日任务
  Future<void> getDailyFitList() async {
    final response = await Api.getDailyFitList();
    dailyFitList.value = response;
    update();
  }

  ///签到
  Future<bool> startSignin() async {
    try {
      return await Api.checkin();
    } catch (e) {
      EasyToast.show("签到失败");
      return false;
    }
  }

  ///积分兑换
  Future<void> exchangePrize(PrizeModel model) async {
    SmartDialog.showLoading(msg: "操作中..");
    try {
      final response = await Api.exchangePrize(model);
      SmartDialog.dismiss();
      if (response) {
        EasyToast.show("兑换成功");
        await userService.updateAll();
        update();
      }
    } catch (e) {
      SmartDialog.dismiss();
      EasyToast.show("兑换失败");
    }
  }

  ///每日任务
  Future<void> getDailyFit(DailyFitModel model) async {}
}
