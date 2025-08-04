import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_info_model.dart';
import 'package:tik_tok_app/model/community/community_release_model.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';
import 'package:tik_tok_app/model/community/upload_video_model.dart';
import 'package:tik_tok_app/model/community/video_tags_model.dart';
import 'package:tik_tok_app/views/community/widget/debouncer.dart';

class CommunityReleasePageController extends GetxController
    with GetTickerProviderStateMixin {
  var topics = <CommunityTopicModel>[].obs;
  var tags = <VideoTagsModel>[].obs;
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  var releaseVideo = UploadVideoModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var selectedNum = 0.obs;
  var selectedTagNum = 0.obs;

  late TabController tabController = TabController(length: 2, vsync: this);

  TextEditingController contentEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  final int maxLength = 500;

  TextEditingController contentEditingController2 = TextEditingController();
  FocusNode focusNode2 = FocusNode();
  final int maxLength2 = 500;

  TextEditingController topicEditingController = TextEditingController();
  FocusNode topicFocusNode = FocusNode();

  final debouncer = Debouncer(milliseconds: 1000);

  @override
  void onInit() {
    super.onInit();
    getPostTopic();
    getVideoTags();
  }

  @override
  void onClose() {
    tabController.dispose();
    focusNode.dispose();
    contentEditingController.dispose();
    focusNode2.dispose();
    contentEditingController2.dispose();
    topicFocusNode.dispose();
    topicEditingController.dispose();
    super.onClose();
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.checkSum = map["checkSum"];
    video.value.size = map["size"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future addVideoImages(List<String> images) async {
    releaseVideo.value.coverImg = images;
  }

  Future addVideo2(Map map) async {
    releaseVideo.value.id = map["id"];
    releaseVideo.value.checkSum = map["checkSum"];
    releaseVideo.value.size = map["size"];
    releaseVideo.value.playTime = map["playTime"];
    releaseVideo.value.videoUrl = map["uri"];
  }

  Future getPostTopic() async {
    final result = await Api.getPostTopic();

    if (result != null) {
      topics.value = result;
    }
    //暂时不要
    // topics.insert(0, CommunityTopicModel.addCreate('创建', true));
  }

  Future getVideoTags() async {
    final result = await Api.getVideoTags();

    if (result != null) {
      tags.value = result;
    }
  }

  Future notifyChanged(int index) async {
    if (topics.isNotEmpty) {
      var list = <CommunityTopicModel>[];
      for (int i = 0; i < topics.length; i++) {
        if (topics[i].selected == true) {
          list.add(topics[i]);
        }
      }

      selectedNum.value = list.length;

      if (selectedNum.value >= 3) {
        EasyToast.show('最多选择3个话题');
        return;
      }

      topics[index].selected = !topics[index].selected!;
      update();
    }
  }

  Future notifyChangedTags(int index) async {
    if (tags.isNotEmpty) {
      var list = <VideoTagsModel>[];
      for (int i = 0; i < tags.length; i++) {
        if (tags[i].selected == true) {
          list.add(tags[i]);
        }
      }

      selectedTagNum.value = list.length;

      if (selectedTagNum.value >= 3) {
        EasyToast.show('最多选择3个标签');
        return;
      }

      tags[index].selected = !tags[index].selected!;
      update();
    }
  }

  Future addTopic(String topicTxt) async {
    if (topics.isNotEmpty) {
      topics.insert(1, CommunityTopicModel.add(topicTxt));
    }
  }

  bool _isreleaseInTest = false;

  Future release(List<CommunityTopicModel> topics) async {
    if (_isreleaseInTest) {
      return;
    }
    if (contentEditingController.text.isEmpty) {
      EasyToast.show('请输入帖子内容');
      return;
    }

    var list = <CommunityTopicModel>[];
    for (int i = 0; i < topics.length; i++) {
      if (topics[i].selected == true) {
        list.add(topics[i]);
      }
    }
    if (list.isEmpty) {
      EasyToast.show('请选择话题');
      return;
    }

    communityRelease.value.title = contentEditingController.text;

    if (communityRelease.value.images != null) {
      communityInfoList.add(
          CommunityInfoModel.addImage2(1, 1, communityRelease.value.images));
    }

    if (communityRelease.value.video != null) {
      communityInfoList.add(
          CommunityInfoModel.addVideo2(2, 2, communityRelease.value.video!));
    }

    communityRelease.value.contents = communityInfoList;
    communityRelease.value.topicList = list;
    communityRelease.value.dynamicMark = 0;

    _isreleaseInTest = true;

    debouncer.run(() async {
      final result = await Api.communityRelease(model: communityRelease.value);

      _isreleaseInTest = false;

      if (result) {
        EasyToast.show('发布成功');
        Get.back();
      }
    });
  }

  bool _isreleaseInTest2 = false;

  Future release2(List<VideoTagsModel> tags) async {
    if (_isreleaseInTest2) {
      return;
    }
    if (contentEditingController2.text.isEmpty) {
      EasyToast.show('请输入抖音内容');
      return;
    }

    if (releaseVideo.value.coverImg == null) {
      EasyToast.show('请选择封面');
      return;
    }

    if (releaseVideo.value.videoUrl!.isEmpty) {
      EasyToast.show('请选择视频');
      return;
    }

    var list = <String>[];
    for (int i = 0; i < tags.length; i++) {
      if (tags[i].selected == true) {
        list.add(tags[i].tagsTitle ?? '');
      }
    }
    if (list.isEmpty) {
      EasyToast.show('请添加标签');
      return;
    }

    releaseVideo.value.title = contentEditingController2.text;
    releaseVideo.value.tagTitles = list;

    _isreleaseInTest2 = true;

    debouncer.run(() async {
      final result = await Api.uploadVideo(model: releaseVideo.value);

      _isreleaseInTest2 = false;

      if (result) {
        EasyToast.show('发布成功');
        Get.back();
      }
    });
  }
}
