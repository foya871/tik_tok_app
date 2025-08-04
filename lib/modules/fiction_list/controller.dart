import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/fiction_cell_model/fiction_cell_model.dart';

class FictionListController extends GetxController {
  final EasyRefreshController easyRefreshController = EasyRefreshController();
  final PagingController<int, FictionCellModel> pagingController =
      PagingController(firstPageKey: 1);

  static const int pageSize = 20;
// classId: 2, fictionSpace: 2,

  static const List<(int?, String)> _classifyList = [
    (null, "全部"),
    (1, "都市激情"),
    (2, "校园春色"),
    (3, "武侠经典"),
    (4, "情色笑话"),
    (5, "家庭乱伦"),
  ];

  List<(int?, String)> get classifyList => _classifyList;

  static const List<(int?, String)> _spaceList = [
    (null, "全部"),
    (1, "长篇小说"),
    (2, "短片小说"),
  ];

  List<(int?, String)> get spaceList => _spaceList;

  final Rxn<int> classId = Rxn<int>();
  final Rxn<int> fictionSpace = Rxn<int>();

  void updateClassId(int? value) {
    classId.value = value;
    pagingController.refresh();
  }

  void updateFictionSpace(int? value) {
    fictionSpace.value = value;
    pagingController.refresh();
  }

  void _fetchFictionList(int page) async {
    try {
      List<FictionCellModel>? result = await httpInstance.post(
          url: "fiction/base/findList",
          body: {
            "classId": classId.value,
            "fictionSpace": fictionSpace.value,
            "page": page,
            "pageSize": pageSize,
          },
          complete: FictionCellModel.fromJson);
      if (result == null || result.isEmpty || result.length < pageSize) {
        pagingController.appendLastPage(result ?? []);
        return;
      }

      pagingController.appendPage(result, page + 1);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _fetchFictionList(pageKey);
    });
  }
}
