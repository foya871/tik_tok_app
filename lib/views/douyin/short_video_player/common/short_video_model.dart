import 'dart:async';

import 'package:dio/dio.dart';
import 'package:tik_tok_app/utils/m3u8_download/m3u8_pre_cache.dart';

import '../../../../http/api/api.dart';
import '../../../../model/play/video_detail_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/logger.dart';

class ShortVideoModel {
  final int index;
  final VideoBaseModel base;
  ShortVideoDetailModel? detail;
  Completer<ShortVideoDetailModel?>? _detailCompleter;
  CancelToken? _cancelToken;

  ShortVideoModel(this.base, {required this.index});

  bool isFetchingDetail() {
    if (_detailCompleter == null) {
      fetchDetail();
    }
    return _detailCompleter!.isCompleted;
  }

  Future<ShortVideoDetailModel?> fetchDetail({
    bool forceRetry = false,
    bool preCache = false,
  }) {
    if (_detailCompleter == null) {
      detail = null;
      _cancelToken = CancelToken();
      _detailCompleter = Completer();
      Api.fetchShortVideoDetail(
        videoId: base.videoId,
        token: _cancelToken,
      ).then((v) {
        detail = v;
        if (preCache && v != null) {
          M3u8PreCache.add(v.authPlayUrl);
        }
        _detailCompleter!.complete(v);
      });
      logger.d('开始加载视频详情  ${base.videoId}, ${base.title}');
      return _detailCompleter!.future;
    } else {
      // 强制重试
      if (forceRetry) {
        _cancelToken?.cancel();
        _detailCompleter = null;
        return fetchDetail(preCache: preCache);
      }
    }
    return _detailCompleter!.future;
  }
}
