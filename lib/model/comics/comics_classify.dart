/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-08 20:42:51
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-08 20:43:46
 * @FilePath: /tik_tok_app/lib/src/modules/comics/comics_classify.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ComicsClassify {
  int? classId;
  String? createdAt;
  String? id;
  String? logo;
  int? sortNum;
  int? status;
  String? title;
  int? type;
  String? updatedAt;

  ComicsClassify({
    this.classId,
    this.createdAt,
    this.id,
    this.logo,
    this.sortNum,
    this.status,
    this.title,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('logo', logo)
      ..put('sortNum', sortNum)
      ..put('status', status)
      ..put('title', title)
      ..put('type', type)
      ..put('updatedAt', updatedAt);
  }

  ComicsClassify.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    logo = json.asString('logo');
    sortNum = json.asInt('sortNum');
    status = json.asInt('status');
    title = json.asString('title');
    type = json.asInt('type');
    updatedAt = json.asString('updatedAt');
  }

  static ComicsClassify toBean(Map<String, dynamic> json) =>
      ComicsClassify.fromJson(json);
}
