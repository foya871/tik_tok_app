import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/views/mine/mine_release/mine_release_list_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/commodity/commodity_classify_model.dart';

class MineReleasePageController extends GetxController {
  RxList<CommodityClassifyModel> classifyItems = <CommodityClassifyModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    getMallClassifyList();
  }

  Future<void> getMallClassifyList() async {
    List<CommodityClassifyModel> resp = await Api.getMallClassifyLists();
    resp.removeWhere((element) => element.title == "购买金币");
    classifyItems.value = resp;
    for (var classify in classifyItems) {
      Get.lazyPut(
          () => MineReleaseListPageController(
              classifyId: classify.id!, classifyTitle: classify.title!),
          tag: classify.id);
    }
    update();
  }

  RxString classifyId = "1".obs;
  RxString commodityDesc = "".obs;
  RxDouble price = 0.0.obs;
  RxList<String> images = <String>[].obs; //图片

  TextEditingController priceEditingController = TextEditingController();
  FocusNode priceFocusNode = FocusNode();

  TextEditingController commodityDescEditingController =
      TextEditingController();
  FocusNode commodityDescFocusNode = FocusNode();

  Future addImages(List<String> params) async {
    images.addAll(params);

    update();
  }

  Future removeImage(String src) async {
    images.remove(src);
    update();
  }

  var moneyInputFormatter =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));

  Future<void> modifyCommodity(int commodityId) async {
    if (classifyId.value == '') {
      EasyToast.show('请选择分类');
      return;
    }

    if (commodityDesc.value.isEmpty) {
      EasyToast.show('请输入账号描述');
      return;
    }

    if (images.isEmpty) {
      EasyToast.show('请上传图片');
      return;
    }

    ///发布商品交易
    final result = await Api.modifyCommodity(
      classifyId: classifyId.value,
      commodityId: commodityId,
      commodityDesc: commodityDesc.value,
      price: price.value,
      images: images,
    );
    if (result == true) {
      EasyToast.show('修改商品成功');
      Get.back();
    }
  }
}
