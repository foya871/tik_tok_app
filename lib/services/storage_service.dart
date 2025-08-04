import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import '../hive/hive_registrar.g.dart';
import '../model/activity/activity_model.dart';
import '../model/advertisements/ad_resp_model.dart';
import '../model/query_model.dart';
import '../model/user/user_info_model.dart';
import '../utils/consts.dart';
import '../utils/enum.dart';
import '../utils/m3u8_download/m3u8_download_record.dart';

enum StorageKey {
  deviceInfo('deviceInfo'),
  //上次成功的域名
  lastSuccessDomain('last_success_domain'),
  deviceId('deviceId'),
  token('token'),
  imageDomain('imageDomain'),
  aiLink('aiLink'),
  //搜索记录
  history('history'),
  //注册密码
  registPassword('registPassword'),

  //资源搜索记录
  resourceSearchHistory('resourceSearchHistory'),

  //用户信息
  userInfo('userInfo'),

  //侧边栏-时长标签
  durationTag('durationTag'),
  //侧边栏-时间标签
  timeTag('timeTag'),
  //侧边栏-视频标签
  videoTag('videoTag'),

  // 缓存对应的value
  durationTagValue('durationTagValue'),
  //侧边栏-时间标签
  timeTagValue('timeTagValue'),
  //侧边栏-视频标签
  videoTagValue('videoTagValue'),

  //初始化签到
  tabbarIndex('tabbarIndex'),
  //广告
  advertisement('advertisement'),
  //固定右边广告
  fixedAd('fixedAd'),

  m3u8RecordNextId('m3u8RecordNextId'),
  // 短视频设置
  shortSettingPlaySpeed('shortSettingPlaySpeed'),
  shortSettingAutoNext('shortSettingAutoNext'),
  shortSettingListMode('shortSettingsListMode'),
  shortSettingAsHome('shortSettingsAsHome'),
  shortSettingBarrage('shortSettingBarrage');

  const StorageKey(this.name);

  final String name;

  @override
  String toString() => name;
}

class StorageService extends GetxService {
  late final Box _box;
  late final Box<M3u8DownloadRecord> _m3u8Box;

  Future<bool> deleteBox(String boxName) async {
    try {
      await Hive.deleteBoxFromDisk(boxName);
      return true; // 删除成功
    } catch (e) {
      return false; // 删除失败
    }
  }

  /// 初始化 StorageService 工具类, 并返回类实例
  Future<StorageService> init() async {
    await Hive.initFlutter();

    Hive.registerAdapters();

    _box = await Hive.openBox(
      Consts.generalBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    _m3u8Box = await Hive.openBox<M3u8DownloadRecord>(
      Consts.m3u8DownloaderBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    return this;
  }

  ValueListenable<Box> listenable(List<StorageKey>? keys) =>
      _box.listenable(keys: keys?.map((e) => e.name).toList());

  StreamSubscription<BoxEvent> listen(
          StorageKey key, ValueCallback<BoxEvent> onData) =>
      _box.watch(key: key.name).listen(onData);

  T? _read<T>(StorageKey key) => _box.get(key.name);

  Future<void> _write<T>(StorageKey key, T value) => _box.put(key.name, value);
  Future<void> _writeIfNotEqual<T>(StorageKey key, T value,
      {bool Function(T? current)? equal}) async {
    final current = _read(key);
    if (current != null) {
      if (equal != null) {
        if (equal(current)) return;
      } else {
        if (value == current) return;
      }
    }
    return _write(key, value);
  }

  Future<void> _delete(StorageKey key) => _box.delete(key.name);

  // deviceId
  String? get deviceId => _read(StorageKey.deviceId);

  Future<void> setDeviceId(String v) => _write(StorageKey.deviceId, v);

  // token
  String? get token => _read(StorageKey.token);

  Future<void> setToken(String v) => _write(StorageKey.token, v);

  Future<void> deleteToken() => _delete(StorageKey.token);

// 图片域名
  String? get imgDomain => _read(StorageKey.imageDomain);

  Future<void> setDomain(String v) => _write(StorageKey.imageDomain, v);

  Future<void> deleteImageDomain() => _delete(StorageKey.imageDomain);
  // ai域名
  String? get aiLink => _read(StorageKey.aiLink);
  Future<void> updateAiLink(String v) => _write(StorageKey.aiLink, v);

  ///ad
  dynamic get advertisement => _read(StorageKey.advertisement);

  Future<void> setAdvertisement(AdRspModel v) async {
    await _write(StorageKey.advertisement, v.toJson());
  }

  Future<void> saveUserInfo(UserInfo v) async {
    final domain = v.imgDomain ?? '';
    final token = v.token ?? '';
    //保存图片域名
    if (domain.isNotEmpty) {
      setDomain(v.imgDomain ?? '');
    }
    //保存token
    if (token.isNotEmpty) {
      setToken(token);
    }

    await _write(StorageKey.userInfo, v.toJson());
  }

  ///fixedAd
  ActivityModel? get fixedAd {
    final json = _read(StorageKey.fixedAd);
    if (json == null) return null;
    final model = ActivityModel.fromJson(Map<String, dynamic>.from(json));
    return model;
  }

  Future<void> setFixedAd(ActivityModel v) async {
    await _write(StorageKey.fixedAd, v.toJson());
  }

  //history
  List<String> get history => _read(StorageKey.history) ?? [];

  Future<void> initHistory() async {
    if (history.isEmpty == true) {
      await _write(StorageKey.history, <String>[]);
    }
  }

  Future<void> setHistory(String v) async {
    if (v.isNotEmpty && history.contains(v)) {
      history.remove(v);
    }
    history.insert(0, v);
    await _write(StorageKey.history, history);
  }

  Future<void> deleteHistory() => _delete(StorageKey.history);

  //域名列表domains
  String get getLastSuccessDomain => _read(StorageKey.lastSuccessDomain) ?? "";

  Future<void> setLastSuccessDomain(String v) =>
      _write(StorageKey.lastSuccessDomain, v);

  /// 资源搜索记录
  List<String> get resourceSearchHistory =>
      _read(StorageKey.resourceSearchHistory) ?? [];

  /// 资源搜索记录
  Future<void> setResourceSearchHistory(String v) async {
    if (!resourceSearchHistory.contains(v)) {
      resourceSearchHistory.insert(0, v);
    }
    await _write(StorageKey.resourceSearchHistory, resourceSearchHistory);
  }

  /// 资源搜索记录
  Future<void> deleteResourceSearchHistory() =>
      _delete(StorageKey.resourceSearchHistory);

  ///注册密码
  String get registerPassword => _read(StorageKey.registPassword) ?? '';

  Future<void> saveRegisterPassword(String v) async {
    await _write(StorageKey.registPassword, v);
  }

  // deviceInfo
  String? get deviceInfo => _read(StorageKey.deviceInfo);

  Future<void> updateDeviceInfo(String v) => _write(StorageKey.deviceInfo, v);

// =============m3u8Box Start==========

  // 加载所有的下载
  Iterable<M3u8DownloadRecord> get allM3u8DownloadRecords => _m3u8Box.values;

  M3u8DownloadRecord? getM3u8DownloadRecord(int videoId) =>
      _m3u8Box.get(videoId);

  Future<void> saveM3u8DownloadRecord(M3u8DownloadRecord record) =>
      _m3u8Box.put(record.videoId, record);

  Future<void> deleteM3u8DownloadRecord(int videoId) =>
      _m3u8Box.delete(videoId);

  Future<void> deleteAllDownloadRcs() => _m3u8Box.clear();

  // ======侧边栏视频标签
  String? get getDurationTag => _read(StorageKey.durationTag);

  Future<void> setDurationTag(String v) => _write(StorageKey.durationTag, v);

  // 时间标签
  String? get getTimeTag => _read(StorageKey.timeTag);

  Future<void> setTimeTag(String v) => _write(StorageKey.timeTag, v);

  // 视频标签
  List<String> get getVideoTag => _read(StorageKey.videoTag) ?? [];

  Future<void> setVideoTag(List<String> v) => _write(StorageKey.videoTag, v);

  // 缓存对应的value
  int? get getDurationTagValue => _read(StorageKey.durationTagValue);

  Future<void> setDurationTagValue(int v) =>
      _write(StorageKey.durationTagValue, v);

  int? get getTimeTagValue => _read(StorageKey.timeTagValue);

  Future<void> setTimeTagValue(int v) => _write(StorageKey.timeTagValue, v);

  List<String>? get getVideoTagValue => _read(StorageKey.videoTagValue);

  Future<void> setVideoTagValue(List<String> v) =>
      _write(StorageKey.videoTagValue, v);
  QueryModel get queryModel => QueryModel(
        createdType: getTimeTagValue,
        playTimeType: getDurationTagValue,
        tagTitles: getVideoTagValue?.join(','),
      );

  int? get getTabbarIndex => _read(StorageKey.tabbarIndex);

  Future<void> setTabbarIndex(int v) => _write(StorageKey.tabbarIndex, v);

  Future<void> setShortSettings({
    double? playSpeed,
    bool? autoNext,
    bool? listMode,
    bool? asHome,
    bool? barrage,
  }) async {
    if (playSpeed != null) {
      await _writeIfNotEqual(StorageKey.shortSettingPlaySpeed, playSpeed);
    }
    if (autoNext != null) {
      await _writeIfNotEqual(StorageKey.shortSettingAutoNext, autoNext);
    }
    if (listMode != null) {
      await _writeIfNotEqual(StorageKey.shortSettingListMode, listMode);
    }
    if (asHome != null) {
      await _writeIfNotEqual(StorageKey.shortSettingAsHome, asHome);
    }
    if (barrage != null) {
      await _writeIfNotEqual(StorageKey.shortSettingBarrage, barrage);
    }
  }

  double get shortSettingPlaySpeed =>
      _read(StorageKey.shortSettingPlaySpeed) ?? 1.0;
  bool get shortSettingListMode =>
      _read(StorageKey.shortSettingListMode) ?? true;
  bool get shortSettingAutoNext =>
      _read(StorageKey.shortSettingAutoNext) ?? true;
  bool get shortSettingAsHome => _read(StorageKey.shortSettingAsHome) ?? false;
  bool get shortSettingBarrage => _read(StorageKey.shortSettingBarrage) ?? true;
}
