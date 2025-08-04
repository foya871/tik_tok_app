import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/ad_banner/insert_ad.dart';
import 'package:tik_tok_app/components/keep_alive_wrapper.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/search/chit_chat_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/enum.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/utils/init_ad_vertisement_info.dart';
import 'package:tik_tok_app/views/community/chat/community_chat_cell.dart';

class CommunityChatListPage extends StatefulWidget {
  const CommunityChatListPage({
    super.key,
    required this.dataType,
    this.loadType,
  });

  final int dataType;
  final int? loadType;

  @override
  State createState() => _CommunityChatListPageState();
}

class _CommunityChatListPageState extends State<CommunityChatListPage> {
  final _pageSize = 40;
  final PagingController<int, ChitChatListModel> _pagingController =
      PagingController(firstPageKey: 1);
  var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.DYNAMIC_INSERT);
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.DYNAMIC_INSERT);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<ChitChatListModel>? result = [];
    if (widget.dataType == 1 || widget.dataType == 2) {
      result = await Api.getChatRoomList(
        type: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, ChitChatListModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<ChitChatListModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              if ((widget.dataType == 1 ||
                      widget.dataType == 2 ||
                      widget.dataType == 3 ||
                      widget.dataType == 4) &&
                  index > 0 &&
                  intervalNum > 0 &&
                  (index + 1) % intervalNum == 0 &&
                  ad != null &&
                  ad?.adId != null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommunityChatCell(model: item),
                    InsertAd(
                      adress: AdPlaceNameEnum.DYNAMIC_INSERT,
                      height: 100.w,
                    ).marginOnly(left: 14.w, right: 14.w, bottom: 8.w),
                  ],
                );
              }
              return CommunityChatCell(model: item);
            },
          ),
        ),
      ),
    );
  }
}
