import 'package:tik_tok_app/components/easy_toast.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/commodity/commodity_model.dart';

const _pageSize = 20;
const _useObs = true;

class MineReleaseListPageController
    extends BaseRefreshSimpleController<CommodityModel> {
  final String classifyId;
  final String classifyTitle;

  MineReleaseListPageController({
    required this.classifyId,
    required this.classifyTitle,
  });

  @override
  bool get useObs => _useObs;
  @override
  Future<List<CommodityModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return Api.getMyCommodityList(
      id: classifyId.toString(),
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  void deleteCommodity(int commodityId) async {
    var result = await Api.deleteCommodity(commodityId);
    if (result != null && result) {
      EasyToast.show('删除成功');
      dataFetcher(1, isRefresh: true);
      update();
    }
  }
}
