import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:tik_tok_app/components/diolog/dialog.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/model/upload_image/upload_model.dart';
import 'package:tik_tok_app/utils/extension.dart';

import '../../http/service/api_service.dart';

/// 上传图片组件
class UploadImageView extends StatefulWidget {
  final double imageSize; // 图片大小
  final double imageRadius; // 图片圆角
  final int maxLength; // 最大上传数量
  final double spacing; // 图片间距
  final EdgeInsets? padding; // 外边距
  final String defaultAddImage; // 默认添加图片
  final String defaultDeleteImage; // 默认删除图片
  final double deleteImageSize; // 删除图片大小
  final Tuple4<double?, double?, double?, double?> imagePositioned; // 图片位置
  final Tuple4<double?, double?, double?, double?>
      deleteImagePositioned; // 删除图片位置
  final Function(List<String> success) onSuccessCallback;

  const UploadImageView({
    super.key,
    this.imageSize = 100,
    this.imageRadius = 8,
    this.maxLength = 9,
    this.spacing = 5,
    this.padding,
    this.defaultAddImage = AppImagePath.app_default_upload_add,
    this.defaultDeleteImage = AppImagePath.app_default_upload_delete,
    this.deleteImageSize = 20,
    this.imagePositioned = const Tuple4(null, null, null, null),
    this.deleteImagePositioned = const Tuple4(null, null, null, null),
    required this.onSuccessCallback,
  });

  @override
  State<UploadImageView> createState() => _UploadImageViewState();
}

class _UploadImageViewState extends State<UploadImageView> {
  ValueNotifier<List<UploadModel>> images = ValueNotifier([]);
  List<String> successImages = [];

  @override
  void dispose() {
    images.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<UploadModel>>(
      valueListenable: images,
      builder: (context, imageList, child) {
        return Wrap(
          spacing: widget.spacing,
          runSpacing: widget.spacing,
          children: [
            ...imageList.map((image) => _buildImageItemView(image)),
            if (imageList.length < widget.maxLength) _buildAddButton(),
          ],
        ).padding(widget.padding);
      },
    );
  }

  /// 构建添加图片按钮
  Widget _buildAddButton() {
    return SizedBox(
      width: widget.imageSize + (widget.deleteImageSize / 2),
      height: widget.imageSize + (widget.deleteImageSize / 2),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: widget.imagePositioned.item1,
            left: widget.imagePositioned.item2 ?? 0,
            right: widget.imagePositioned.item3,
            bottom: widget.imagePositioned.item4 ?? 0,
            child: ImageView(
              src: widget.defaultAddImage,
              width: widget.imageSize,
              height: widget.imageSize,
              borderRadius: BorderRadius.circular(widget.imageRadius),
              fit: BoxFit.cover,
            ).onOpaqueTap(_pickImage),
          ),
        ],
      ),
    );
  }

  /// 构建已上传图片项
  Widget _buildImageItemView(UploadModel image) {
    return SizedBox(
      width: widget.imageSize + (widget.deleteImageSize / 2),
      height: widget.imageSize + (widget.deleteImageSize / 2),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: widget.imagePositioned.item1,
            left: widget.imagePositioned.item2 ?? 0,
            right: widget.imagePositioned.item3,
            bottom: widget.imagePositioned.item4 ?? 0,
            child: ImageView(
              src: image.path,
              width: widget.imageSize,
              height: widget.imageSize,
              borderRadius: BorderRadius.circular(widget.imageRadius),
              fit: BoxFit.cover,
            ),
          ),

          //正在上传，显示进度和进度数值
          if (image.status == UploadStatus.uploading)
            Positioned(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: widget.imageSize / 2,
                    height: widget.imageSize / 2,
                    child: CircularProgressIndicator(
                      value: image.progress,
                      strokeWidth: 3,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),
                  Text(
                    "${(image.progress * 100).toInt()}%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          //上传失败，显示重试按钮
          if (image.status == UploadStatus.error)
            Column(
              children: [
                IconButton(
                  onPressed: () => _uploadImage(image),
                  icon: Icon(Icons.refresh,
                      color: Colors.white, size: widget.imageSize / 3),
                ),
                const Text("点击重试", style: TextStyle(color: Colors.redAccent)),
              ],
            ),

          // 删除按钮
          Positioned(
            top: widget.deleteImagePositioned.item1 ?? 0,
            left: widget.deleteImagePositioned.item2,
            right: widget.deleteImagePositioned.item3 ?? 0,
            bottom: widget.deleteImagePositioned.item4,
            child: ImageView(
              src: widget.defaultDeleteImage,
              width: widget.deleteImageSize,
              height: widget.deleteImageSize,
            ).onOpaqueTap(() => _removeImage(image)),
          ),
        ],
      ),
    );
  }

  /// 选择图片
  Future<void> _pickImage() async {
    if (await Permission.photos.isDenied) {
      await Permission.photos.request();
    }
    List<AssetEntity>? assets = await AssetPicker.pickAssets(
      Get.context!,
      pickerConfig: AssetPickerConfig(
        maxAssets: widget.maxLength - images.value.length,
        requestType: RequestType.image,
      ),
    );
    if (assets != null && assets.isNotEmpty) {
      for (var asset in assets) {
        Uint8List? bytes = await asset.originBytes;
        if (bytes == null) return;
        UploadModel uploadModel = UploadModel(
          path: "", // 初始为空，成功后赋值
          status: UploadStatus.queuing,
          progress: 0.0,
          bytes: bytes,
        );
        _uploadImage(uploadModel);
      }
    }
  }

  ///上传图片
  void _uploadImage(UploadModel uploadModel) async {
    images.value = [...images.value, uploadModel];

    httpInstance.uploadImage(uploadModel.bytes, (int count, int total) {
      uploadModel.status = UploadStatus.uploading;
      uploadModel.progress = count / total;
      setState(() {});
    }).then((resp) {
      if (resp != null) {
        uploadModel.path = resp.fileName!;
        uploadModel.status = UploadStatus.success;
        successImages.add(resp.fileName!); // 记录成功上传的图片
      } else {
        uploadModel.status = UploadStatus.error;
      }
      widget.onSuccessCallback(successImages);
      setState(() {});
    });
  }

  /// 移除图片
  void _removeImage(UploadModel image) {
    // 如果图片正在上传，不能删除
    if (image.status == UploadStatus.uploading) {
      showToast("图片正在上传，无法删除");
      return;
    }

    // 从上传列表中移除
    images.value = images.value.where((e) => e != image).toList();
    successImages.remove(image.path);

    widget.onSuccessCallback(successImages);

    setState(() {});
  }
}
