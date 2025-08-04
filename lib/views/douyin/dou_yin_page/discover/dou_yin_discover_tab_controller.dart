import '../../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';

const _useObs = true;
const _pageSize = 60;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final int sortType;

  _DataKeeper({required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.fetchShortVideoList(
        page: page,
        pageSize: _pageSize,
        sortType: sortType,
      );

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class DouYinDiscoverTabController extends BaseRefreshDefaultTabController {
  static final tabs = [
    ('推荐', 1),
    ('最新', 2),
    ('周热', 3),
    ('最多收藏', 4),
    ('随机排序', 5),
  ];

  static const tabIndexLatest = 1;
  static const defaultTabIndex = tabIndexLatest;

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(sortType: tabs[key.index].$2);
  }
}
