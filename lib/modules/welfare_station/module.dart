import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:tik_tok_app/model/sys_partner_model/sys_partner_model.dart';
import 'package:tik_tok_app/model/sys_station_model/sys_station_model.dart';

import 'controller.dart';

class WelfareStationModule extends GetView<WelfareStationController> {
  const WelfareStationModule({super.key});

  Widget _buildTabBar(List<SysStationModel> stationList) {
    return TabBar(
        unselectedLabelStyle: TextStyle(
          fontSize: 17.w,
          color: const Color(0xff666666),
        ),
        labelStyle: TextStyle(
          fontSize: 17.w,
          color: const Color(0xff000000),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 1.5.w,
        indicatorPadding: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 4.w),
        indicator: EasyFixedIndicator(
          color: const Color(0xfff50b4c),
          width: 28.w,
          height: 2.w,
        ),
        dividerColor: Colors.transparent,
        dividerHeight: 0,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        tabs: stationList.map((e) => Tab(text: e.name)).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.stationList.isEmpty
          ? const SizedBox.shrink()
          : DefaultTabController(
              length: controller.stationList.length,
              child: Scaffold(
                backgroundColor: const Color(0xfff0f0f0),
                appBar: AppBar(
                  backgroundColor: const Color(0xfff0f0f0),
                  title: _buildTabBar(controller.stationList),
                  bottom: controller.domain.value.isNotEmpty
                      ? PreferredSize(
                          preferredSize: Size.fromHeight(20.w),
                          child: Container(
                            padding: EdgeInsets.only(top: 4.w, bottom: 4.w),
                            child: Text.rich(TextSpan(
                              children: [
                                TextSpan(
                                    text: " 本站永久域名:",
                                    style: TextStyle(
                                        fontSize: 14.w,
                                        color: const Color(0xff333333),
                                        fontWeight: FontWeight.w500)),
                                TextSpan(
                                    text: controller.domain.value,
                                    style: TextStyle(
                                        fontSize: 14.w,
                                        color: const Color(0xfff50d4b))),
                              ],
                            )),
                          ),
                        )
                      : null,
                ),
                body: TabBarView(
                  children: [
                    ...controller.stationList.map(
                        (e) => _AppListByStation(stationId: e.stationId ?? 0)),
                  ],
                ),
              ),
            );
    });
  }
}

class _AppListByStation extends StatefulWidget {
  const _AppListByStation({
    super.key,
    required this.stationId,
  });

  final int stationId;

  @override
  State<_AppListByStation> createState() => _AppListByStationState();
}

class _AppListByStationState extends State<_AppListByStation> {
  List<SysPartnerModel> partnerList = [];

  final WelfareStationController controller =
      Get.find<WelfareStationController>();

  @override
  void initState() {
    super.initState();
    controller.getPartnerList(widget.stationId).then((value) {
      setState(() {
        partnerList = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      childAspectRatio: 64 / (64 + 5 + 18),
      mainAxisSpacing: 10.w,
      crossAxisSpacing: 10.w,
      shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(left: 14.w, right: 14.w, bottom: 50.w),
      children: [
        ...partnerList
                .map((e) => GestureDetector(
                      onTap: () {
                        controller.report(id: e.id ?? "", link: e.link ?? "");
                      },
                      child: Column(
                        spacing: 5.w,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          AspectRatio(
                              aspectRatio: 1,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.w),
                                child: ImageView(
                                  src: e.icon ?? "",
                                  fit: BoxFit.cover,
                                ),
                              )),
                          Text(
                            e.name ?? "",
                            style: TextStyle(
                                color: const Color(0xff333333), fontSize: 13.w),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ),
                    ))
                .toList() ??
            [],
      ],
    );
  }
}
