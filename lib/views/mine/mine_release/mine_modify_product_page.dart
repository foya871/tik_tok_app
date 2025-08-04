import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/app_bar/app_bar_view.dart';
import 'package:tik_tok_app/components/image_upload/image_upload.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/commodity/commodity_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'mine_release_page_controller.dart';

class MineModifyProductPage extends StatefulWidget {
  const MineModifyProductPage({super.key});

  @override
  State<MineModifyProductPage> createState() => _MineModifyProductPageState();
}

class _MineModifyProductPageState extends State<MineModifyProductPage> {
  final controller = Get.find<MineReleasePageController>();

  int? commodityId;

  late CommodityModel commodity;
  String? classifyTitle;
  int? classifyId;
  @override
  void initState() {
    super.initState();
    onPageLoad();
  }

  void onPageLoad() {
    commodityId = Get.arguments['commodityId'];
    commodity = Get.arguments['commodity'];
    classifyTitle = Get.arguments['classifyTitle'];
    controller.commodityDescEditingController.text =
        commodity.commodityDesc ?? "";
    controller.priceEditingController.text = commodity.price.toString();
    controller.images.clear();
    controller.addImages(commodity.images ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MineReleasePageController>(
      init: controller,
      builder: (_) {
        return Scaffold(
          backgroundColor: COLOR.color_161616,
          appBar: AppBarView(
            titleText: classifyTitle ?? "",
          ),
          body: _buildBody(),
        );
      },
    );
  }

  void success(List<String> images) {
    controller.addImages(images);
  }

  _buildBody() {
    return Flex(
      direction: Axis.vertical,
      children: <Widget>[
        Expanded(
          child: CustomScrollView(
            slivers: <Widget>[
              _buildImageView(),
              SizedBox(
                width: 332.w,
                child: TextView(
                  text: "最多上传9张，封面尺寸建议232*300，默认第一张为封面",
                  fontSize: 11.w,
                  color: COLOR.color_999999,
                ),
              ).marginOnly(top: 15.w).sliver,
              _buildDesc(),
              SizedBox(
                height: 20.w,
              ).sliver,
              _buildPrice(),
              commodity.type == 1
                  ? TextView(
                      text: "温馨提示：年卡及年卡以上会员用户且会员剩余天数大于7天才可进行交易账号，否则不能发布账号交易。",
                      fontSize: 13.w,
                      color: COLOR.white.withValues(alpha: 0.4),
                    ).marginOnly(top: 15.w).sliver
                  : const SizedBox().sliver,
              SizedBox(
                height: 30.w,
              ).sliver,
            ],
          ).marginOnly(left: 14.w, right: 14.w),
        ),
        Container(
          width: double.infinity,
          height: 40.w,
          margin: EdgeInsets.only(
              left: 14.w,
              bottom: kIsWeb ? 20.w : ScreenUtil().bottomBarHeight + 14.w,
              right: 14.w),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('AppImagePath.community_icon_button_332_40'),
            ),
          ),
          child: TextView(
            text: "提交",
            fontSize: 14.w,
            color: COLOR.white,
            fontWeight: FontWeight.w500,
          ),
        ).onOpaqueTap(
          () async {
            await controller.modifyCommodity(commodity.commodityId!);
          },
        ),
      ],
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  _buildImageView() {
    return Obx(() => Wrap(
          spacing: 7.w,
          runSpacing: 7.w,
          children: [
            ...controller.images.map((v) {
              return _buildImageViewItem(v);
            }),
            controller.images.length < 9
                ? ImageUpload(
                    success: (v) {
                      controller.addImages(v);
                      if (mounted) {
                        setState(() {});
                      }
                    },
                    limit: 9 - controller.images.length,
                    isVertical: true,
                  )
                : const SizedBox.shrink()
          ],
        )).sliver;
  }

  _buildImageViewItem(String src) {
    return Stack(
      children: [
        Container(
          width: 106.w,
          height: 137.w,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: Styles.borderRadius.xs),
          child: ImageView(src: src),
        ),
        Positioned(
          top: 5.w,
          right: 5.w,
          child: Image.asset(
            'AppImagePath.community_add_delete',
            width: 20.w,
            height: 20.w,
          ).onOpaqueTap(() {
            controller.removeImage(src);
            if (mounted) {
              setState(() {});
            }
          }),
        ),
      ],
    );
  }

  _buildDesc() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '账号描述',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          width: 332.w,
          height: 100.w,
          decoration: BoxDecoration(
            color: COLOR.color_212326,
            borderRadius: BorderRadius.circular(6.w),
          ),
          child: TextField(
            focusNode: controller.commodityDescFocusNode,
            controller: controller.commodityDescEditingController,
            maxLines: 5,
            style: TextStyle(
              color: COLOR.white,
              fontSize: 14.w,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '请输入账号描述',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_999999,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {
              if (text.isNotEmpty) {
                controller.commodityDesc.value = text;
              }
            },
          ),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(top: 15.w).sliver;
  }

  _buildPrice() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '设置价格',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          width: 332.w,
          height: 44.w,
          decoration: BoxDecoration(
            color: COLOR.color_212326,
            borderRadius: BorderRadius.circular(6.w),
          ),
          child: TextField(
            focusNode: controller.priceFocusNode,
            controller: controller.priceEditingController,
            maxLines: 1,
            maxLength: 3,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              controller.moneyInputFormatter,
              LengthLimitingTextInputFormatter(3),
            ],
            style: TextStyle(
              color: COLOR.white,
              fontSize: 14.w,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '请输入价格',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_999999,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
              prefixText: '¥',
            ),
            onChanged: (text) {
              if (text.isNotEmpty) {
                controller.price.value = double.tryParse(text) ?? 0.0;
              }
            },
          ),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(top: 15.w).sliver;
  }
}
