import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marqueer/marqueer.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/sys_special_cell_model/sys_special_cell_model.dart';
import 'package:tik_tok_app/utils/ad_jump.dart';

class SpecialsModule extends StatefulWidget {
  const SpecialsModule({super.key});

  @override
  State<SpecialsModule> createState() => _SpecialsModuleState();
}

class _SpecialsModuleState extends State<SpecialsModule> {
  final MarqueerController marqueerController = MarqueerController();

  List<SysSpecialCellModel> specials = [];

  List<SysSpecialCellModel> get fist4Specials => specials.take(4).toList();

  List<SysSpecialCellModel> get lastSpecials => specials.skip(4).toList();

  @override
  void initState() {
    super.initState();
    _initSpecials();
  }

  void _initSpecials() async {
    final resp = await Api.getSpecialAreas();
    if (resp != null) {
      setState(() {
        specials = resp;
      });
    }
  }

  Widget _buildSpecialsItem(SysSpecialCellModel e) {
    return SizedBox(
      width: 54.w,
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              jumpExternalAddress(e.link ?? '', {
                "type": 4,
                "adId": e.id,
                "address": "顶部专区广告",
              });
            },
            child: AspectRatio(
              aspectRatio: 1,
              child: ClipOval(
                child: ImageView(src: e.icon ?? ''),
              ),
            ),
          ),
          Text(
            e.name ?? '',
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.white,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFirst4Specials() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ...fist4Specials.map((e) => _buildSpecialsItem(e)),
      ],
    );
  }

  Widget _buildLastSpecials() {
    return SizedBox(
        width: double.infinity,
        height: 78.w,
        child: Marqueer(
          // interaction: false,
          // restartAfterInteraction: true,
          // pps: 100,

          /// optional
          controller: marqueerController,

          /// optional
          direction: MarqueerDirection.rtl,

          /// optional
          // restartAfterInteractionDuration: const Duration(seconds: 6),

          /// optional
          // restartAfterInteraction: false,
          separatorBuilder: (context, index) => SizedBox(width: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 10.w,
            children: [
              ...lastSpecials.map((e) => _buildSpecialsItem(e)),
            ],
          ),
        ));
    // return Row(
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   spacing: 10.w,
    //   children: [
    //     ...lastSpecials.map((e) => _buildSpecialsItem(e)),
    //   ],
    // );
  }

  @override
  Widget build(BuildContext context) {
    return specials.isEmpty
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14.w,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (fist4Specials.isNotEmpty) _buildFirst4Specials(),
              if (lastSpecials.isNotEmpty) _buildLastSpecials(),
            ],
          );
    // return specials.isEmpty
    //     ? const SizedBox.shrink()
    //     : GridView.count(
    //         crossAxisCount: 4,
    //         childAspectRatio: 54.w / 78.w,
    //         shrinkWrap: true,
    //         physics: const NeverScrollableScrollPhysics(),
    //         mainAxisSpacing: 4.w,
    //         crossAxisSpacing: 32.w,
    //         children: specials.map((e) => _buildSpecialsItem(e)).toList(),
    //       );
  }
}
