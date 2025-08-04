import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/components/easy_toast.dart';
import 'package:tik_tok_app/components/image_upload/image_upload.dart';
import 'package:tik_tok_app/components/video_upload/video_upload.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/community/video_tags_model.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:tik_tok_app/views/community/release/community_release_page_controller.dart';

class CommunityReleaseVideoPage extends StatefulWidget {
  const CommunityReleaseVideoPage({super.key});

  @override
  State createState() => _CommunityReleaseVideoPageState();
}

class _CommunityReleaseVideoPageState extends State<CommunityReleaseVideoPage> {
  final controller = Get.find<CommunityReleasePageController>();
  var tags = <VideoTagsModel>[];
  var selectedTagNum = 0;

  @override
  void initState() {
    getVideoTags();
    super.initState();
  }

  Future getVideoTags() async {
    final result = await Api.getVideoTags();

    if (result != null) {
      setState(() {
        tags = result;
      });
    }
  }

  Future notifyChangedTags(int index) async {
    if (tags.isNotEmpty) {
      if (tags[index].selected == true) {
        setState(() {
          tags[index].selected = false;
        });
        return;
      }

      var list = <VideoTagsModel>[];
      for (int i = 0; i < tags.length; i++) {
        if (tags[i].selected == true) {
          list.add(tags[i]);
        }
      }

      selectedTagNum = list.length;

      if (selectedTagNum >= 3) {
        EasyToast.show('最多选择3个标签');
        return;
      }

      setState(() {
        tags[index].selected = !tags[index].selected!;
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
        focusNode: controller.focusNode2,
        controller: controller.contentEditingController2,
        maxLines: null,
        maxLength: controller.maxLength2,
        keyboardType: TextInputType.multiline,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 0.w, horizontal: 0.w),
          hintText: '请输入抖音内容…',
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
              '选择封面',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '(最多选择1张封面)',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        ImageUpload(
          limit: 1,
          success: (v) {
            controller.addVideoImages(v);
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
            controller.addVideo2(v);
          },
        ).marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 20.w).sliver;
  }

  _buildTags() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '添加标签',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '(最多选择3个标签)',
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
                children: tags.isNotEmpty
                    ? tags.asMap().entries.map((e) {
                        var model = e.value;
                        return Container(
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: COLOR.white_10,
                            borderRadius: BorderRadius.circular(2.w),
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: 8.w, top: 8.w, right: 8.w),
                            child: Text(
                              '#${model.tagsTitle}',
                              style: TextStyle(
                                color: model.selected == true
                                    ? COLOR.color_FACC00
                                    : COLOR.white_80,
                                fontSize: 13.w,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ).onOpaqueTap(() {
                          notifyChangedTags(e.key);
                        });
                      }).toList()
                    : [])
            .marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 20.w).sliver;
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
              _buildTags(),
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
            controller.release2(tags);
          },
        ),
      ],
    );
  }
}
