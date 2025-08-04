import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/picture_cell/picture_cell.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';

import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/no_more/no_data.dart';
import 'my_favorites_picture_page_controller.dart';

class MyFavoritesPicturePage extends GetView<MyFavoritesPicturePageController> {
  const MyFavoritesPicturePage({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedGridView(
        pagingController: controller.pagingController,
        padding: EdgeInsets.all(14.w),
        builderDelegate: PagedChildBuilderDelegate<PictureCellModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return PictureCell(picture: value);
            }),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12.w,
          crossAxisSpacing: 3.w,
          childAspectRatio: 109 / 168,
        ),
      ),
    );
  }
}
