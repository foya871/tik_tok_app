/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-02-27 12:51:46
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-03-01 18:32:39
 * @FilePath: /xhs_app/lib/model/community/collection_base_model.dart
 * @Description: 
 * Copyright (c) 2025 by ${git_name} email: ${git_email}, All Rights Reserved.
 */
import 'package:json2dart_safe/json2dart.dart';

class CollectionBaseModel {
  String? collectionCoverImg;
  int? collectionId;
  String? collectionName;
  String? createdAt;
  int? dynamicNum;
  int? sortNum;
  int? userId;
  bool? isSelected;
  CollectionBaseModel({
    this.collectionCoverImg,
    this.collectionId,
    this.collectionName,
    this.createdAt,
    this.dynamicNum,
    this.sortNum,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('collectionCoverImg', collectionCoverImg)
      ..put('collectionId', collectionId)
      ..put('collectionName', collectionName)
      ..put('createdAt', createdAt)
      ..put('dynamicNum', dynamicNum)
      ..put('sortNum', sortNum)
      ..put('userId', userId)
      ..put('isSelected', isSelected);
  }

  CollectionBaseModel.fromJson(Map<String, dynamic> json) {
    collectionCoverImg = json.asString('collectionCoverImg');
    collectionId = json.asInt('collectionId');
    collectionName = json.asString('collectionName');
    createdAt = json.asString('createdAt');
    dynamicNum = json.asInt('dynamicNum');
    sortNum = json.asInt('sortNum');
    userId = json.asInt('userId');
    isSelected = json.asBool('isSelected');
  }

  static CollectionBaseModel toBean(Map<String, dynamic> json) =>
      CollectionBaseModel.fromJson(json);
}
