import 'package:tik_tok_app/model/query_model.dart';
import 'package:tik_tok_app/utils/enum.dart';

class LocationEvent {
  int loadType;
  String provinces;
  String cityName;
  LocationEvent(this.loadType, this.provinces, this.cityName);
}

class ClearLocationEvent {
  int loadType;
  String cityName;
  ClearLocationEvent(this.loadType, this.cityName);
}

class BloggerRefreshEvent {
  String tabName;
  BloggerRefreshEvent(this.tabName);
}

class VideoLayoutEvent {
  VideoLayout layout;
  VideoLayoutEvent(this.layout);
}

///抖音界面刷新
class QueryEvent {
  QueryModel query;
  QueryEvent(this.query);
}

///刷新搜索页面和视频结果
class SearchEvent {
  String keyword;
  SearchEvent(this.keyword);
}

///关注，刷新个人主页
class FollowEvent {
  bool isAttention;
  int toUserId;
  FollowEvent(this.toUserId, this.isAttention);
}

class UpdateCityEvent {
  String cityName;
  UpdateCityEvent(this.cityName);
}

class RefreshCommunityListEvent {
  final int dataType;
  final int loadType;

  RefreshCommunityListEvent({
    required this.dataType,
    required this.loadType,
  });
}
