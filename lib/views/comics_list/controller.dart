import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';
import 'package:tik_tok_app/model/comics_classify_cell_model/comics_classify_cell_model.dart';
import 'package:tik_tok_app/model/comics_tag_cell_model/comics_tag_cell_model.dart';

class ComicsListController extends GetxController {
  final PagingController<int, ComicsCellModel> pagingController =
      PagingController(firstPageKey: 1);

  final EasyRefreshController easyRefreshController = EasyRefreshController();

  static const int pageSize = 20;

  static const List<(int?, String)> _comicsTypeList = [
    (null, "全部"),
    (1, "成人漫画"),
    (2, "青年漫画"),
  ];

  static const List<(bool?, String)> _isEndList = [
    (null, "全部"),
    (true, "已完结"),
    (false, "连载中"),
  ];

  static const List<(int?, String)> _orderTypeList = [
    (null, "全部"),
    (1, "人气"),
    (2, "最新更新"),
  ];

  List<(int?, String)> get comicsTypeList => _comicsTypeList;

  List<(bool?, String)> get isEndList => _isEndList;

  List<(int?, String)> get orderTypeList => _orderTypeList;

  final Rxn<int> comicsType = Rxn<int>(_comicsTypeList.first.$1);

  final Rxn<int> tagId = Rxn<int>();

  final Rxn<int> classId = Rxn<int>();

  final Rxn<bool> isEnd = Rxn<bool>(_isEndList.first.$1);

  final Rxn<int> orderType = Rxn<int>(_orderTypeList.first.$1);

  final RxList<ComicsClassifyCellModel> classifyList =
      <ComicsClassifyCellModel>[].obs;

  final RxList<ComicsTagCellModel> tagList = <ComicsTagCellModel>[].obs;

  Future<void> _fetchComicsList(int page) async {
    try {
      List<ComicsCellModel>? result = await httpInstance.post(
          url: "comics/base/findList",
          body: {
            "classId": classId.value,
            "comicsType": comicsType.value,
            "isEnd": isEnd.value,
            "orderType": orderType.value,
            "tagId": tagId.value,
            "page": page,
            "pageSize": pageSize,
          },
          complete: ComicsCellModel.fromJson);

      if (result == null || result.isEmpty || result.length < pageSize) {
        pagingController.appendLastPage(result ?? []);
        return;
      }

      pagingController.appendPage(result, page + 1);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> _fetchComicsClassifyList() async {
    try {
      List<ComicsClassifyCellModel>? result = await httpInstance.get(
          url: "comics/other/classList",
          complete: ComicsClassifyCellModel.fromJson);

      if (result != null && result.isNotEmpty) {
        classifyList.value = [ComicsClassifyCellModel(title: "全部"), ...result];
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> _fetchComicsTagList() async {
    try {
      List<ComicsTagCellModel>? result = await httpInstance.get(
          url: "comics/other/tagList", complete: ComicsTagCellModel.fromJson);

      if (result != null && result.isNotEmpty) {
        tagList.value = [ComicsTagCellModel(title: "全部"), ...result];
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void updateComicsType(int? value) {
    comicsType.value = value;
    pagingController.refresh();
  }

  void updateTagId(int? value) {
    tagId.value = value;
    pagingController.refresh();
  }

  void updateClassId(int? value) {
    classId.value = value;
    pagingController.refresh();
  }

  void updateIsEnd(bool? value) {
    isEnd.value = value;
    pagingController.refresh();
  }

  void updateOrderType(int? value) {
    orderType.value = value;
    pagingController.refresh();
  }

  @override
  void onInit() {
    pagingController.addPageRequestListener((pageKey) {
      _fetchComicsList(pageKey);
    });
    _fetchComicsClassifyList();
    _fetchComicsTagList();
    super.onInit();
  }
}
