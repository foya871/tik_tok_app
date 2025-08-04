/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-07 11:06:24
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-18 23:10:45
 * @FilePath: /tik_tok_app/lib/views/mine/sign_in/sign_in_page_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 *  
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/mine/daily_task_model.dart';
import 'package:tik_tok_app/model/mine/exchange_integral_record_model.dart';
import 'package:tik_tok_app/model/mine/integral_prizes_model.dart';
import 'package:tik_tok_app/model/mine/sign_in_rules_model.dart';
import 'package:tik_tok_app/model/mine/user_sign_in_model.dart';
import 'package:tik_tok_app/services/user_service.dart';

class SignInPageController extends GetxController {
  final userService = Get.find<UserService>();
  Rx<UserSignInModel> userSignIn = UserSignInModel().obs;
  RxList<IntegralPrizesModel> integralPrizes = <IntegralPrizesModel>[].obs;
  RxList<DailyTaskModel> dailyTasks = <DailyTaskModel>[].obs;
  RxList<SignInRuleModel> rules = <SignInRuleModel>[].obs;
  RxList<ExchangeIntegralRecordModel> records =
      <ExchangeIntegralRecordModel>[].obs;

  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, ExchangeIntegralRecordModel> pagingControllers =
      PagingController(firstPageKey: 1);

  int recordsPageIndex = 1;

  @override
  void onInit() {
    super.onInit();

    _fetchUserSignInInfo();
    _fetchTasks();
  }

  void _fetchUserSignInInfo() async {
    try {
      userSignIn.value = await Api.getUserSignIn() ?? UserSignInModel();
    } finally {}
  }

  void _fetchTasks() async {
    final tasks = await Api.getMissionTaskInfo();
    integralPrizes.value = tasks?.integralPrizes ?? [];
    dailyTasks.value = tasks?.dailyTasks ?? [];
  }

  void checkIn() async {
    final result = await Api.userSignInCheckIn();
    if (result) {
      _fetchTasks();
      _fetchUserSignInInfo();
    }
  }

  void receiveIntegral(int? id) async {
    assert(id != null, "福利任务id不能为null");
    final result = await Api.userReceiveIntegral(id!);
    if (result) {
      _fetchTasks();
      _fetchUserSignInInfo();
    }
  }

  void exchangeIntegral(int? prizeId) async {
    assert(prizeId != null, "福利兑换id不能为null");
    final result = await Api.integralExchange(prizeId!);
    if (result) {
      _fetchUserSignInInfo();
    }
  }

  void getSignInRules() async {
    rules.value = await Api.getSignInRules() ?? [];
  }

  void getExchangeRecords({required bool isRefresh}) {
    if (isRefresh) {
      recordsPageIndex = 1;
    }
    Api.getExchangeIntegralRecords(recordsPageIndex).then((response) {
      if (response != null && response.isNotEmpty) {
        if (isRefresh) {
          pagingControllers.refresh();
        }
        pagingControllers.appendPage(response, recordsPageIndex);
        recordsPageIndex++;
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }
}

class MissionTasks {
  final List<IntegralPrizesModel> integralPrizes;
  final List<DailyTaskModel> dailyTasks;

  MissionTasks({
    this.integralPrizes = const [],
    this.dailyTasks = const [],
  });

  factory MissionTasks.fromMap(Map<String, dynamic> map) {
    return MissionTasks(
      integralPrizes: (map['integralPrizes'] as List<dynamic>?)
              ?.map((item) =>
                  IntegralPrizesModel.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
      dailyTasks: (map['dailyTasks'] as List<dynamic>?)
              ?.map((item) =>
                  DailyTaskModel.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
