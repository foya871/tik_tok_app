part of 'api.dart';

extension ApiSignin on _Api {
  ///获取签到列表
  Future<SigninModel> getCheckinList() async {
    try {
      final response = await httpInstance.get(
        url: 'checkin/list',
        complete: SigninModel.fromJson,
      );
      return response ?? SigninModel();
    } catch (e) {
      return SigninModel();
    }
  }

  /// 获取积分兑换列表
  Future<List<PrizeModel>> getPrizeRedemptionItems() async {
    try {
      final response = await httpInstance.get(
        url: 'PrizeRedemption/list',
        complete: PrizeModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取每日任务列表
  Future<List<DailyFitModel>> getDailyFitList() async {
    try {
      final response = await httpInstance.get(
        url: 'dailyFitUser/fitUserInfo',
        complete: DailyFitModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 用户点击签到
  Future<bool> checkin() async {
    try {
      await httpInstance.get(
        url: 'checkin/clickToCheckin',
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 用户兑换奖品
  Future<bool> exchangePrize(PrizeModel model) async {
    try {
      await httpInstance.post(
        url: 'PrizeRedemption/clickRedeem',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
