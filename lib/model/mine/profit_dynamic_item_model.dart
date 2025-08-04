/*
 * @Author: wangdazhuang
 * @Date: 2024-10-17 19:28:16
 * @LastEditTime: 2024-10-18 09:34:55
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /tik_tok_app/lib/src/model/mine/profit_dynamic_item_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

class ProfitDynamicItemModel {
  int? id;
  String? name;
  String? createdAt;
  String? image;
  String? desc;
  double? gold;
  double? returnGold;
  ProfitDynamicItemModel({
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('name', name)
      ..put('returnGold', returnGold)
      ..put('id', id)
      ..put('createdAt', createdAt)
      ..put('gold', gold)
      ..put('desc', desc)
      ..put('image', image);
  }

  ProfitDynamicItemModel.fromJson(Map<String, dynamic> json) {
    image = json.asString('image');
    createdAt = json.asString('createdAt');
    name = json.asString('name');
    id = json.asInt('id');
    desc = json.asString('desc');
    gold = json.asDouble('gold');
    returnGold = json.asDouble('returnGold');
  }
}
