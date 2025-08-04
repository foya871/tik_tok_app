import 'package:json2dart_safe/json2dart.dart';

import 'choice_card_model.dart';

class ChoiceReleaseModel {
  List<ChoiceCardModel>? cardPriceList;
  String? choiceTitle;
  String? coverImg;
  String? desc;
  String? detailCoverImg;

  ChoiceReleaseModel({
    this.cardPriceList,
    this.choiceTitle,
    this.coverImg,
    this.desc,
    this.detailCoverImg,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardPriceList', cardPriceList?.map((v) => v.toJson()).toList())
      ..put('choiceTitle', choiceTitle)
      ..put('coverImg', coverImg)
      ..put('desc', desc)
      ..put('detailCoverImg', detailCoverImg);
  }

  ChoiceReleaseModel.fromJson(Map<dynamic, dynamic> json) {
    cardPriceList = json.asList<ChoiceCardModel>(
        'cardPriceList', (v) => ChoiceCardModel.fromJson(v));
    choiceTitle = json.asString('choiceTitle');
    coverImg = json.asString('coverImg');
    desc = json.asString('desc');
    detailCoverImg = json.asString('detailCoverImg');
  }
}
