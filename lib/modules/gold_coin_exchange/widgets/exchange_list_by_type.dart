import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/goods_card_cell_model/goods_card_cell_model.dart';
import 'package:tik_tok_app/routes/routes.dart';
import 'package:tik_tok_app/services/user_service.dart';

class ExchangeListByType extends StatefulWidget {
  const ExchangeListByType({super.key, required this.type});
  final int type;

  @override
  State<ExchangeListByType> createState() => _ExchangeListByTypeState();
}

class _ExchangeListByTypeState extends State<ExchangeListByType> {
  List<GoodsCardCellModel> dataList = [];
  final TextEditingController _textEditingController = TextEditingController();

  bool? _showFace;

  static const String dialogTag = "type4dialogtag";

  void _getExchangeList() async {
    try {
      final result = await httpInstance.get(
          url: "goodsCard/list",
          queryMap: {"type": widget.type, "page": 1, "pageSize": 50},
          complete: GoodsCardCellModel.fromJson);
      dataList = result;
      setState(() {});
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void _exchange(int cardId) async {
    // Get.find<UserService>().exchangePrize(model);
    try {
      await httpInstance.post(url: "goodsCard/buy", body: {"cardId": cardId});
      EasyToast.show("兑换成功");
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      Get.find<UserService>().updateAll();
      _getExchangeList();
    }
  }

  bool _isSubmiting = false;

  void _submit() async {
    if (_textEditingController.text.isEmpty) {
      EasyToast.show("请输入您的联系方式");
      return;
    }
    if (_isSubmiting) return;
    _isSubmiting = true;
    SmartDialog.showLoading(msg: "预约中...");
    try {
      await httpInstance.post(url: "goodsCard/meetReservation", body: {
        "contactDetails": _textEditingController.text,
        "showFace": _showFace
      });
      EasyToast.show("预约成功");
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _getExchangeList();
      _isSubmiting = false;
      SmartDialog.dismiss();
      SmartDialog.dismiss(tag: dialogTag);
    }
  }

  void useType4() {
    SmartDialog.show(
      tag: dialogTag,
      alignment: Alignment.center,
      builder: _dialogBuilder,
      onDismiss: () {
        _textEditingController.clear();
        _showFace = null;
      },
    );
  }

  Widget _dialogBuilder(BuildContext context) {
    return Container(
      width: 300.w,
      height: 200.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10.w)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "裸聊预约",
            style: TextStyle(
                fontSize: 22.w,
                fontWeight: FontWeight.w900,
                color: const Color(0xff333333)),
          ),
          // Text(
          //   "请输入您的联系方式",
          //   style: TextStyle(
          //       fontSize: 16.w,
          //       fontWeight: FontWeight.w500,
          //       color: const Color(0xff333333)),
          // ),
          Container(
            width: 280.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: const Color(0xffe6e6e6),
              borderRadius: BorderRadius.circular(10.w),
            ),
            child: TextField(
              controller: _textEditingController,
              decoration: InputDecoration(
                hintText: "请输入您的联系方式",
                hintStyle:
                    TextStyle(fontSize: 16.w, color: const Color(0xff999999)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(left: 10.w, right: 10.w),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              _submit();
            },
            child: Container(
              width: 120.w,
              height: 40.w,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: Color(0xfff50d4b)),
              child: Text(
                "确定",
                style: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                    color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _use() {
    switch (widget.type) {
      case 1:
        Get.toAiHome();
        break;
      case 2:
        Get.toNamed(Routes.cityMeet);
        break;
      case 3:
        // 成人游戏
        Get.toNamed(Routes.adultGames);
        break;
      default:
        // 在线裸聊
        useType4();
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    _getExchangeList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 20.w),
      child: Column(
        spacing: 6.w,
        children: [
          ...dataList.map((e) => Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 8.0.w),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w),
                        color: const Color(0xff2c2e39),
                      ),
                      padding: EdgeInsets.all(8.w),
                      child: Row(
                        spacing: 6.w,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10.w),
                            child: ImageView(
                              src: e.img ?? "",
                              width: 42.w,
                              height: 42.w,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${e.cardName} ${e.times}次",
                                  style: TextStyle(
                                      fontSize: 14.w,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "${e.desc}",
                                  style: TextStyle(
                                      fontSize: 12.w,
                                      color:
                                          Colors.white.withValues(alpha: 0.6)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (e.exchanged == true) {
                                if (widget.type == 4) {
                                  _showFace = e.showFace ?? false;
                                }
                                _use();
                              } else {
                                _exchange(e.cardId ?? 0);
                              }
                            },
                            child: Stack(
                              children: [
                                Image.asset(
                                  e.exchanged == true
                                      ? AppImagePath.pay_bg_exchanged_btn
                                      : AppImagePath.pay_bg_exchange_btn,
                                  width: 110.w,
                                  height: 30.w,
                                ),
                                Positioned(
                                    left: 0.w,
                                    top: 0,
                                    bottom: 0,
                                    right: 50.w,
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "金币${e.price}",
                                        style: TextStyle(
                                          color: const Color(0xfff50b4c),
                                          fontSize: 13.w,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (e.discount != null)
                    Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 49.w,
                          height: 18.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xffffce6a),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10.w),
                              bottomLeft: Radius.circular(10.w),
                            ),
                          ),
                          child: Text(
                            "${e.discount}折",
                            style: TextStyle(
                                fontSize: 10.w, color: const Color(0xff8f4500)),
                          ),
                        ))
                ],
              )),
        ],
      ),
    );
  }
}
