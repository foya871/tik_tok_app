/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 17:15:15
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 15:19:46
 * @FilePath: /tik_tok_app/lib/model/advertisements/app_update.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class AppUpdateModel {
  bool? hasNewVersion;
  String? info;
  bool? isForceUpdate;
  String? link;
  int? packageType;
  String? size;
  String? versionNum;

  AppUpdateModel({
    this.hasNewVersion,
    this.info,
    this.isForceUpdate,
    this.link,
    this.packageType,
    this.size,
    this.versionNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('hasNewVersion', hasNewVersion)
      ..put('info', info)
      ..put('isForceUpdate', isForceUpdate)
      ..put('link', link)
      ..put('packageType', packageType)
      ..put('size', size)
      ..put('versionNum', versionNum);
  }

  AppUpdateModel.fromJson(Map<String, dynamic> json) {
    hasNewVersion = json.asBool('hasNewVersion');
    info = json.asString('info');
    isForceUpdate = json.asBool('isForceUpdate');
    link = json.asString('link');
    packageType = json.asInt('packageType');
    size = json.asString('size');
    versionNum = json.asString('versionNum');
  }

  static AppUpdateModel toBean(Map<String, dynamic> json) =>
      AppUpdateModel.fromJson(json);
  AppUpdateModel.test() {
    this.hasNewVersion = true;
    this.info =
        "这是更新内容这是更新内容这是更新\nhttps://www.baidu.com'内容这是更新内容这是更新内容这是更新内容这是更新内容这是更新内容";
    this.isForceUpdate = false;
    this.link = 'https://www.baidu.com';
  }
}
