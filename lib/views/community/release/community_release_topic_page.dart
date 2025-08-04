import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_upload/image_upload.dart';
import 'package:tik_tok_app/components/video_upload/video_upload.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/community_topic_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/release/community_release_page_controller.dart';

class CommunityReleaseTopicPage extends StatefulWidget {
  const CommunityReleaseTopicPage({super.key});

  @override
  State createState() => _CommunityReleaseTopicPageState();
}

class _CommunityReleaseTopicPageState extends State<CommunityReleaseTopicPage> {
  final controller = Get.find<CommunityReleasePageController>();
  var topics = <CommunityTopicModel>[];
  var selectedNum = 0;

  @override
  void initState() {
    getPostTopic();
    super.initState();
  }

  Future getPostTopic() async {
    final result = await Api.getPostTopic();

    if (result != null) {
      setState(() {
        topics = result;
      });
    }
  }

  Future notifyChanged(int index) async {
    if (topics.isNotEmpty) {
      if (topics[index].selected == true) {
        setState(() {
          topics[index].selected = false;
        });
        return;
      }

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < topics.length; i++) {
        if (topics[i].selected == true) {
          list.add(topics[i]);
        }
      }

      selectedNum = list.length;

      if (selectedNum >= 3) {
        EasyToast.show('最多选择3个话题');
        return;
      }

      setState(() {
        topics[index].selected = !topics[index].selected!;
      });
    }
  }

  _buildContent() {
    return Container(
      width: double.infinity,
      height: 250.w,
      decoration: const BoxDecoration(
        color: COLOR.transparent,
      ),
      child: TextField(
        focusNode: controller.focusNode,
        controller: controller.contentEditingController,
        maxLines: null,
        maxLength: controller.maxLength,
        keyboardType: TextInputType.multiline,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 0.w, horizontal: 0.w),
          hintText: '请输入帖子内容…',
          counterText: '',
          hintStyle: TextStyle(
            color: COLOR.white_60,
            fontSize: 14.w,
          ),
          border: InputBorder.none,
        ),
      ),
    ).marginOnly(top: 5.w).sliver;
  }

  _buildImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '选择图片',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '(选填，最多选择9张图片)',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        ImageUpload(
          success: (v) {
            controller.addImages(v);
          },
        ).marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 10.w).sliver;
  }

  _buildVideo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '选择视频',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '(选填，最多选择一个视频)',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        VideoUpload(
          success: (v) {
            controller.addVideo(v);
          },
        ).marginOnly(top: 12.w),
        Text(
          '温馨提示：上传视频大小小于等于600M',
          style: TextStyle(
            color: COLOR.white_60,
            fontSize: 12.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 8.w),
      ],
    ).marginOnly(top: 20.w).sliver;
  }

  _buildTopic() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '选择话题',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '(最多选择3个话题)',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        Wrap(
                spacing: 7.w,
                runSpacing: 8.w,
                children: topics.isNotEmpty
                    ? topics.asMap().entries.map((e) {
                        var model = e.value;
                        return Container(
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: model.isCreate == true
                                ? COLOR.color_f50d4b
                                : COLOR.white_10,
                            borderRadius: BorderRadius.circular(2.w),
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: 8.w, top: 8.w, right: 8.w),
                            child: Text(
                              model.isCreate == true
                                  ? '+${model.name}'
                                  : '#${model.name}',
                              style: TextStyle(
                                color: model.isCreate == true
                                    ? COLOR.white
                                    : model.selected == true
                                        ? COLOR.color_FACC00
                                        : COLOR.white_80,
                                fontSize: 13.w,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ).onOpaqueTap(() {
                          if (model.isCreate == true) {
                            createTopicDialog();
                          } else {
                            notifyChanged(e.key);
                          }
                        });
                      }).toList()
                    : [])
            .marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 20.w).sliver;
  }

  Future createTopicDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 300.w,
            height: 230.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(15.w),
                      child: SizedBox(width: 15.w),
                    ),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          '创建标签',
                          style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 18.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.w),
                      child: Image.asset(
                        AppImagePath.community_dialog_close,
                        width: 18.w,
                        height: 18.w,
                      ),
                    ).onOpaqueTap(() {
                      Navigator.pop(context);
                    }),
                  ],
                ),
                Container(
                  width: 272.w,
                  height: 90.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_EEEEEE,
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  child: TextField(
                    focusNode: controller.topicFocusNode,
                    controller: controller.topicEditingController,
                    textAlign: TextAlign.left,
                    maxLines: 1,
                    maxLength: 8,
                    keyboardType: TextInputType.multiline,
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 15.w, horizontal: 8.w),
                      hintText: '请输入创建标签，最多8个字',
                      counterText: '',
                      hintStyle: TextStyle(
                        color: COLOR.color_999999,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ).marginOnly(left: 14.w, top: 5.w, right: 14.w),
                Container(
                  width: 272.w,
                  height: 42.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.community_dialog_submit),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '确定',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 16.w,
                      ),
                    ),
                  ),
                )
                    .marginOnly(left: 14.w, top: 18.w, right: 14.w)
                    .onOpaqueTap(() {
                  if (controller.topicEditingController.text.isEmpty) {
                    EasyToast.show('请输入创建标签');
                    return;
                  }
                  controller.addTopic(controller.topicEditingController.text);
                  controller.topicEditingController.text = '';
                  Navigator.pop(context);
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: Axis.vertical,
      children: <Widget>[
        Expanded(
          child: CustomScrollView(
            slivers: <Widget>[
              _buildContent(),
              _buildImage(),
              _buildVideo(),
              _buildTopic(),
              SizedBox(
                height: 80.w,
              ).sliver,
            ],
          ).marginOnly(left: 14.w, right: 14.w),
        ),
        Image.asset(
          AppImagePath.community_release_btn,
          width: double.infinity,
          height: 42.w,
        )
            .marginOnly(left: 14.w, bottom: kIsWeb ? 20.w : 12.w, right: 14.w)
            .onOpaqueTap(
          () async {
            controller.release(topics);
          },
        ),
      ],
    );
  }
}
