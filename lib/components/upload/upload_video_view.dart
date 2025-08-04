import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../http/service/api_service.dart';
import '../../utils/utils.dart';

///上传视频
class UploadVideoView extends StatefulWidget {
  final String? title;

  // 宽度、高度、图片圆角、删除图片大小、
  final double imageWidth, imageHeight, imageRadius, deleteImageSize;

  //背景图片、默认删除图片
  final String backgroundImage, defaultDeleteImage;

  // 图片位置、删除图片位置
  final Tuple4<double?, double?, double?, double?> imagePositioned,
      deleteImagePositioned; // 图片位置
  /// id  title   uri  playTime   checkSum
  final Function(Tuple5<String, String, String, String, String>)
      onSuccessCallback;

  const UploadVideoView({
    super.key,
    this.title,
    this.imageWidth = 110,
    this.imageHeight = 110,
    this.imageRadius = 8,
    this.backgroundImage = AppImagePath.app_default_upload_add,
    this.defaultDeleteImage = AppImagePath.app_default_upload_delete,
    this.deleteImageSize = 20,
    this.imagePositioned = const Tuple4(null, null, null, null),
    this.deleteImagePositioned = const Tuple4(null, null, null, null),
    required this.onSuccessCallback,
  });

  @override
  State<UploadVideoView> createState() => _UploadVideoViewState();
}

class _UploadVideoViewState extends State<UploadVideoView> {
  ValueNotifier<double> progress = ValueNotifier(0.0);
  CancelToken token = CancelToken();
  List<CancelToken> tokenList = List<CancelToken>.of([]);
  final chunkSize = 1 * 1024 * 1024;
  int finished = 0;

  ///缩略图
  Uint8List? thumbnailImage;

  double width = 0, height = 0;

  @override
  void initState() {
    width = (widget.imageWidth) + (widget.deleteImageSize / 2);
    height = (widget.imageHeight) + (widget.deleteImageSize / 2);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ValueListenableBuilder<double>(
        valueListenable: progress,
        builder: (context, value, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: widget.imagePositioned.item1,
                left: widget.imagePositioned.item2 ?? 0,
                right: widget.imagePositioned.item3,
                bottom: widget.imagePositioned.item4 ?? 0,
                child: value <= 0
                    ? ImageView(
                        src: widget.backgroundImage,
                        width: widget.imageWidth,
                        height: widget.imageHeight,
                        borderRadius: BorderRadius.circular(widget.imageRadius),
                        fit: BoxFit.fill,
                      ).onOpaqueTap(() => _selectVideo())
                    : thumbnailImage != null && thumbnailImage!.isNotEmpty
                        ? ClipRRect(
                            borderRadius:
                                BorderRadius.circular(widget.imageRadius),
                            child: Image.memory(
                              thumbnailImage!,
                              width: widget.imageWidth,
                              height: widget.imageHeight,
                              fit: BoxFit.fill,
                            ),
                          )
                        : const SizedBox.shrink(),
              ),

              //正在上传，显示进度和进度数值
              if (value > 0 && value < 1)
                Positioned(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: width / 2,
                        height: height / 2,
                        child: CircularProgressIndicator(
                          value: value,
                          strokeWidth: 3,
                          valueColor:
                              const AlwaysStoppedAnimation(Colors.white),
                        ),
                      ),
                      Text(
                        "${(value * 100).toInt()}%",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.w,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

              // 删除按钮
              if (value == 1 &&
                  thumbnailImage != null &&
                  thumbnailImage!.isNotEmpty)
                Positioned(
                  top: widget.deleteImagePositioned.item1 ?? 0,
                  left: widget.deleteImagePositioned.item2,
                  right: widget.deleteImagePositioned.item3 ?? 0,
                  bottom: widget.deleteImagePositioned.item4,
                  child: ImageView(
                    src: widget.defaultDeleteImage,
                    width: widget.deleteImageSize,
                    height: widget.deleteImageSize,
                  ).onOpaqueTap(() => _removeVideo()),
                ),
            ],
          );
        },
      ),
    );
  }

  ///选择视频
  _selectVideo() async {
    if (await Permission.storage.isDenied) {
      await Permission.storage.request();
    }
    if (await Permission.photos.isDenied) {
      await Permission.photos.request();
    }
    List<AssetEntity>? assets = await AssetPicker.pickAssets(
      Get.context!,
      pickerConfig: const AssetPickerConfig(
        maxAssets: 1,
        requestType: RequestType.video,
      ),
    );
    if (assets == null || assets.isEmpty) {
      return;
    }
    AssetEntity assetEntity = assets.first;
    Uint8List? bytes = await assetEntity.originBytes;
    thumbnailImage = await assetEntity.thumbnailData;
    if (bytes != null) {
      _uploadVideo(
          bytes, widget.title ?? assetEntity.title ?? '', assetEntity.duration);
    }
  }

  ///上传视频前的处理
  _uploadVideo(Uint8List bytes, String title, int duration) async {
    String taskId = Utils.md5String(title.split('.').first);
    var chunkNum = (bytes.length / chunkSize).ceil();
    int limit = 3;
    List<int> list = List.generate(chunkNum, (idx) => idx);
    var count = 0;
    var videoId = "";
    var url = "";
    await Future.wait(list.map((item) async {
      while (count >= limit) {
        await Future.delayed(const Duration(milliseconds: 500));
      }
      count++;

      var file = (item == list.length - 1)
          ? bytes.sublist(item * chunkSize)
          : bytes.sublist(item * chunkSize, (item + 1) * chunkSize);
      try {
        tokenList.add(token);

        /// 分片上传
        var resp = await _startUploadVideo(taskId, file, item);
        if (resp != null) {
          videoId = resp['id'];
          url = resp['videoUri'];
        }
        finished++;

        progress.value = (((finished) / chunkNum));
      } catch (e) {
        _startUploadVideo(taskId, file, item);
      } finally {
        count--;
      }
    }));
    await httpInstance.post(url: "upload/videoOk", isFile: true, body: {
      "checkSum": taskId,
      "id": videoId,
      "title": title,
      "type": 1,
    });
    progress.value = 1;
    widget.onSuccessCallback.call(Tuple5(
      videoId,
      title,
      url,
      '$duration',
      taskId,
    ));
  }

  ///开始上传视频
  _startUploadVideo(String taskId, Uint8List bytes, int pos) async {
    return await httpInstance.multiPartFormPost(
        url: "upload/video",
        isVideo: true,
        file: bytes,
        token: token,
        body: {
          "pos": pos,
          "taskId": taskId,
        });
  }

  /// 移除视频
  void _removeVideo() {
    ///正在上传取消上传
    ///上传成功则移除
    progress.value = 0;
    thumbnailImage = null;

    setState(() {});
  }

  @override
  dispose() {
    token.cancel();
    for (var element in tokenList) {
      element.cancel();
    }
    super.dispose();
  }
}
