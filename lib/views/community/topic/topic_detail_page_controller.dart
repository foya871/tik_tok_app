import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopicDetailPageController extends GetxController
    with GetTickerProviderStateMixin {
  var topic = CommunityTopicModel.empty().obs;
  var topicId = ''.obs;
  late TabController tabController = TabController(length: 4, vsync: this);
  final RxInt tabIndex = 0.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      topicId.value = Get.parameters['topicId'] ?? '';
      getTopicDetail(topicId.value);
    }
    super.onInit();

    tabController.addListener(() {
      tabIndex.value = tabController.index;
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getTopicDetail(String topicId) async {
    final result = await Api.getTopicInfo(topicId: topicId);

    if (result != null) {
      topic.value = result;
    }
  }
}
