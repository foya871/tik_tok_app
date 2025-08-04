import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tik_tok_app/components/app_bg_view.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/no_more/no_data.dart';
import 'package:tik_tok_app/components/no_more/no_more.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/search/chit_chat_list_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/my_group_chat/my_group_chat_controller.dart';

class MyGroupChatPage extends GetView<MyGroupChatController> {
  const MyGroupChatPage({super.key});

  _buildAddView() {
    return AppBgView(
      height: 90.w,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: AppImagePath.icons_group_chat_add,
            width: 28.w,
            height: 28.w,
          ),
          7.verticalSpace,
          TextView(
            text: "创建群聊",
            fontSize: 13.w,
            color: COLOR.color_999999,
            fontWeight: FontWeight.w600,
          )
        ],
      ),
      onTap: () {
        Get.toNamed(Routes.createGroupChat);
        // controller.networkForCreateGroupChat();
      },
    );
  }

  _buildTabbar() {
    var indicatorColor = COLOR.color_f50b4c;
    var selectedColor = COLOR.white;
    var unselectedColor = COLOR.white_50;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 17.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 17.w,
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      height: 30.w,
      child: Container(
        alignment: Alignment.centerLeft,
        child: TabBar(
          controller: controller.tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: selectedStyle,
          unselectedLabelStyle: unselectedStyle,
          indicatorColor: indicatorColor,
          dividerHeight: 0,
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 24.w),
          indicator: EasyFixedIndicator(
              color: indicatorColor,
              width: 21.w,
              height: 2.w,
              borderRadius: BorderRadius.circular(1.w)),
          tabs: const [
            Tab(text: '加入的群聊'),
            Tab(text: '创建的群聊'),
          ],
        ),
      ),
    );
  }

  _buildGroupChatItem(ChitChatListModel groupChat) {
    return AppBgView(
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(5.w),
      height: 80.w,
      child: Stack(
        children: [
          Row(
            children: [
              5.5.w.horizontalSpace,
              ImageView(
                src: groupChat.roomLogo ?? "",
                width: 119.w,
                height: 68.w,
                borderRadius: BorderRadius.circular(5.w),
              ),
              9.5.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextView(
                      text: groupChat.roomName ?? "",
                      color: Colors.white,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    2.w.verticalSpace,
                    TextView(
                      text:
                          "已加入 ${groupChat.roomTotalNum ?? 0}/${groupChat.maximumNum ?? 0}}",
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12.w,
                    ),
                    2.w.verticalSpace,
                    TextView(
                      text: groupChat.newMessage ?? "",
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12.w,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              16.horizontalSpace
            ],
          ),
          if (groupChat.official == true)
            const Positioned(
                top: 0,
                right: 0,
                child: ImageView(src: AppImagePath.search_icon_official))
        ],
      ),
      onTap: () {
        if (groupChat.roomId == null) {
          return;
        }
        Get.toGroupChat(
            roomId: groupChat.roomId!,
            roomName: groupChat.roomName ?? "",
            groupOwnerId: groupChat.userId ?? 0);
      },
    );
  }

  Widget _buildContentView({required int type}) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () {
        controller.fetchGroupChatList(isRefresh: true, type: type);
      },
      onLoad: () {
        controller.fetchGroupChatList(isRefresh: false, type: type);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers[type]!,
        padding: EdgeInsets.symmetric(vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<ChitChatListModel>(
          firstPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          itemBuilder: (_, value, __) {
            return _buildGroupChatItem(value);
          },
        ),
        separatorBuilder: (_, __) => 8.verticalSpace,
      ),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        14.verticalSpace,
        _buildAddView(),
        20.verticalSpace,
        _buildTabbar(),
        10.verticalSpace,
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs
                .map((e) => _buildContentView(type: e.item2).keepAlive)
                .toList(),
          ),
        ),
      ],
    ).paddingHorizontal(14.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161824,
      appBar: AppBar(
        title: const TextView(text: "我的群聊"),
        backgroundColor: COLOR.color_161824,
        bottom: PreferredSize(
          preferredSize: const Size(0, 0),
          child: Divider(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
      ),
      body: _buildBodyView(),
    );
  }
}
