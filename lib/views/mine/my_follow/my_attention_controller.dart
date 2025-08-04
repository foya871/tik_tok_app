import 'package:easy_refresh/easy_refresh.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/mine/fans_follower_model.dart';

class MyAttentionController
    extends BaseRefreshSimpleController<FansFollowerModel> {
  @override
  bool get useObs => true;

  @override
  Future<List<FansFollowerModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final resp = await Api.getFollowersFans(
      type: 1,
      page: page,
    );
    for (var element in resp) {
      element.attention = true;
    }
    return resp;
  }

  @override
  bool noMoreChecker(List resp) {
    return resp.length < 20;
  }

  //取消或者关注
  Future<IndicatorResult> follwersCancel(
      {required int toUserId, required bool attention}) async {
    try {
      await Api.communityAttention(toUserId: toUserId, isAttention: attention);
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
