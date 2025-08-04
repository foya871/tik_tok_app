import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/fiction_cell/widget.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/fiction_cell_model/fiction_cell_model.dart';

class MyFavoritesFictionPage extends StatefulWidget {
  const MyFavoritesFictionPage({super.key});

  @override
  State<MyFavoritesFictionPage> createState() => _MyFavoritesFictionPageState();
}

class _MyFavoritesFictionPageState extends State<MyFavoritesFictionPage> {
  static const int pageSize = 20;

  final PagingController<int, FictionCellModel> pagingController =
      PagingController(firstPageKey: 1);

  final EasyRefreshController easyRefreshController = EasyRefreshController();

  void _fetchComicsList(int page) async {
    try {
      List<FictionCellModel>? result = await httpInstance.get(
          url: "fiction/like/list",
          queryMap: {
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
  void initState() {
    pagingController.addPageRequestListener((pageKey) {
      _fetchComicsList(pageKey);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      onRefresh: () async {
        pagingController.refresh();
      },
      child: PagedMasonryGridView<int, FictionCellModel>(
        padding:
            EdgeInsets.only(left: 14.w, right: 14.w, top: 10.w, bottom: 100.w),
        pagingController: pagingController,
        gridDelegateBuilder: (context) =>
            const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 10.w,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        builderDelegate: PagedChildBuilderDelegate<FictionCellModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => FictionCellWidget(
                fictionId: item.fictionId ?? 0,
                fictionTitle: item.fictionTitle ?? "",
                coverImg: item.coverImg ?? "",
                chapterId: item.chapterNewNum ?? 0)),
      ),
    );
  }
}
