import 'package:json2dart_safe/json2dart.dart';

class RewardModel {
  int? price;
  bool? isSelect;

  RewardModel.add(
    int this.price,
  );

  RewardModel({
    this.price,
    this.isSelect,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('price', price)
      ..put('isSelect', isSelect);
  }

  RewardModel.fromJson(Map<String, dynamic> json) {
    price = json.asInt('price');
    isSelect = json.asBool('isSelect');
  }

  static RewardModel toBean(dynamic json) => RewardModel.fromJson(json);
}
