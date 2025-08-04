import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/mine/withdraw/withdraw_tab_child_page.dart';
import 'package:tik_tok_app/views/mine/withdraw/withdraw_tab_child_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WithdrawPage extends StatefulWidget {
  const WithdrawPage({super.key});

  @override
  State<WithdrawPage> createState() => _WithdrawPageState();
}

class _WithdrawPageState extends State<WithdrawPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: '微信'),
    Tab(text: '支付宝'),
    Tab(text: '银行卡'),
    Tab(text: 'USDT'),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      appBar: AppBar(
        backgroundColor: COLOR.color_161616,
        title: const Text('提现'),
        bottom: PreferredSize(
            preferredSize: Size(double.infinity, 30.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                controller: tabController,
                tabs: tabs,
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                dividerHeight: 0,
                labelColor: COLOR.white,
                unselectedLabelColor: COLOR.color_999999,
                indicatorColor: COLOR.color_FACC00,
                indicatorPadding: EdgeInsets.only(bottom: 6.w),
              ),
            )),
      ),
      body: TabBarView(
        controller: tabController,
        children: tabs.asMap().keys.map((index) {
          Get.lazyPut(() =>
              WithdrawTabChildPageController(tabName: tabs[index].text ?? ""));
          return const WithdrawTabChildPage().keepAlive;
        }).toList(),
      ),
    );
  }
}
