import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/comics_cell/widget.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/comics_cell_model/comics_cell_model.dart';

class MyFavoritesComicsPage extends StatefulWidget {
  const MyFavoritesComicsPage({super.key});

  @override
  State<MyFavoritesComicsPage> createState() => _MyFavoritesComicsPageState();
}

class _MyFavoritesComicsPageState extends State<MyFavoritesComicsPage> {
  static const int pageSize = 20;

  final PagingController<int, ComicsCellModel> pagingController =
      PagingController(firstPageKey: 1);

  final EasyRefreshController easyRefreshController = EasyRefreshController();

  void _fetchComicsList(int page) async {
    try {
      List<ComicsCellModel>? result = await httpInstance.get(
          url: "comics/like/list",
          queryMap: {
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
      child: PagedMasonryGridView<int, ComicsCellModel>(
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
        builderDelegate: PagedChildBuilderDelegate<ComicsCellModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) => ComicsCellWidget(
              comicsId: item.comicsId ?? 0,
              comicsTitle: item.comicsTitle ?? "",
              isEnd: item.isEnd ?? false,
              coverImg: item.coverImg ?? "",
              isWatched: item.watched ?? false),
        ),
      ),
    );
  }
}
