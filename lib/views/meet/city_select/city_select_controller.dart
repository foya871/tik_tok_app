import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/meet/region_list_model.dart';

class CitySelectController extends GetxController {
  var listHot = <ListHot>[].obs;
  var listRegion = <ListRegion>[].obs;

  var citys = <String, List<ListRegion>>{}.obs;
  var isSearching = false.obs;

  TextEditingController textEditingController = TextEditingController();

  fetchRegions() async {
    final region = await Api.fetchRegionList();
    if (region != null) {
      listHot.value = region.listHot;
      listRegion.value = region.listRegion;
      citys.value = groupCities(listRegion);
    }
  }

  filterBySearchKeyword(String keyword) {
    if (keyword.isEmpty) {
      isSearching.value = false;
      citys.value = groupCities(listRegion);
    } else {
      isSearching.value = true;
      final filtered = listRegion.where((item) {
        return item.name.contains(keyword);
      }).toList();
      citys.value = groupCities(filtered);
    }
  }

  // 按首字母分组
  Map<String, List<ListRegion>> groupCities(List<ListRegion> cities) {
    Map<String, List<ListRegion>> groupedCities = {};
    final sorted =
        cities.sorted(((a, b) => a.pinyin[0].compareTo(b.pinyin[0])));
    for (var city in sorted) {
      String initial = city.pinyin[0].toUpperCase();
      if (!groupedCities.containsKey(initial)) {
        groupedCities[initial] = [];
      }
      groupedCities[initial]!.add(city);
    }
    return groupedCities;
  }

  @override
  void onInit() {
    super.onInit();

    fetchRegions();
  }
}
