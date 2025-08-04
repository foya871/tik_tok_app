import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/event_bus/event_bus.dart';
import 'package:tik_tok_app/event_bus/events/events.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/query_model.dart';
import 'package:tik_tok_app/services/storage_service.dart';

import 'main_drawer_state.dart';

class MainDrawerController extends GetxController {
  final MainDrawerState state = MainDrawerState();

  final StorageService storageService = Get.find<StorageService>();

  final durationTag = "不限".obs;
  final timeTag = "不限".obs;
  RxList<String> videoTags = <String>['不限'].obs;
  RxList<String> selectVideoTags = <String>['不限'].obs;
  int pageSize = 100;

  // 重置
  reset() {
    durationTag.value = "不限";
    timeTag.value = "不限";
    selectVideoTags.clear();
    selectVideoTags.add('不限');
  }

  // 确定
  confirm() {
    storageService.setDurationTag(durationTag.value);
    storageService.setTimeTag(timeTag.value);
    storageService.setVideoTag(selectVideoTags);
    storageService.setDurationTagValue(queryplayTimeType(durationTag.value));
    storageService.setTimeTagValue(queryCreatedType(timeTag.value));
    storageService.setVideoTagValue(queryVideoTags());

    String tagTitles = storageService.getVideoTagValue == null ||
            storageService.getVideoTagValue!.isEmpty
        ? ""
        : storageService.getVideoTagValue!.length == 1
            ? storageService.getVideoTagValue![0]
            : storageService.getVideoTagValue!.join(',');
    QueryModel query = QueryModel(
      playTimeType: storageService.getDurationTagValue,
      createdType: storageService.getTimeTagValue,
      tagTitles: tagTitles,
    );
    EventBusInst.fire(QueryEvent(query));
    Navigator.pop(Get.context!);
  }

  choiseVideoTag(String tag) {
    if (tag == '不限') {
      selectVideoTags.clear();
      selectVideoTags.add(tag);
    } else {
      if (selectVideoTags.contains('不限')) {
        selectVideoTags.remove('不限');
        selectVideoTags.add(tag);
      } else {
        selectVideoTags.contains(tag)
            ? selectVideoTags.remove(tag)
            : selectVideoTags.add(tag);
      }
    }
  }

  @override
  void onInit() {
    durationTag.value = storageService.getDurationTag ?? "不限";
    timeTag.value = storageService.getTimeTag ?? "不限";
    selectVideoTags.addAll(storageService.getVideoTag);
    if (selectVideoTags.isEmpty) {
      selectVideoTags.add('不限');
    }
    super.onInit();
  }

  @override
  void onReady() {
    getVideoTagsList(1);
    super.onReady();
  }

  // 获取视频标签列表
  Future<void> getVideoTagsList(page) async {
    final result = await Api.fetchVideoTagsList(page: page, pageSize: pageSize);
    if (result != null) {
      videoTags.addAll(result.map((e) => '#${e['tagsTitle']}').toList());
      if (result.length >= pageSize) {
        getVideoTagsList(page + 1);
      }
    }
  }

  // -------------
  int queryplayTimeType(String tag) {
    switch (tag) {
      case '不限':
        return 0;
      case '3分钟之内':
        return 1;
      case '3~5分钟':
        return 2;
      case '5~15分钟':
        return 3;
      case '15~30分钟':
        return 4;
      case '30~1小时':
        return 5;
      case '1小时以上':
        return 6;
      default:
        return 0;
    }
  }

  int queryCreatedType(String tag) {
    switch (tag) {
      case '不限':
        return 0;
      case '近7天':
        return 1;
      case '近30天':
        return 2;
      case '近半年':
        return 3;
      case '近一年':
        return 4;
      default:
        return 0;
    }
  }

  List<String> queryVideoTags() {
    if (selectVideoTags.contains('不限')) {
      return [];
    } else {
      return selectVideoTags.map((e) {
        if (e.contains('#')) {
          return e.replaceFirst('#', '');
        } else {
          return e;
        }
      }).toList();
    }
  }
}
