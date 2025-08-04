import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'package:tik_tok_app/assets/styles.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/image_upload_resp_model.dart';
import 'package:tik_tok_app/model/upload_image/upload_image.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';

import 'package:tik_tok_app/utils/logger.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageUpload extends StatefulWidget {
  const ImageUpload({
    super.key,
    required this.success,
    this.limit = 9,
    this.isVertical,
    this.isCover = false,
    this.width,
    this.height,
    this.defaultImage,
    this.defaultImageScale = 1.0,
    this.closeIcon,
    this.backgroundColor,
    this.borderRadius,
  });

  final int limit;
  final Function success;
  final bool? isVertical;
  final bool isCover;
  final double? width;
  final double? height;
  final String? defaultImage;
  final double defaultImageScale;
  final String? closeIcon;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  @override
  State<StatefulWidget> createState() => _ImageUpload();
}

class _ImageUpload extends State<ImageUpload> {
  ValueNotifier<List<UploadImageModel>> images = ValueNotifier([]);
  List<PlatformFile> webFiles = [];
  List<String?> appFiles = [];

  void getPermission() async {
    if (!kIsWeb) {
      var status = await Permission.photos.request();
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }
      if (status.isGranted) {
        selectImages();
      }
    } else {
      selectImages();
    }
  }

  void selectImages() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );
    if (result != null) {
      var idx = images.value.length;
      images.value = [
        ...images.value,
        ...result.files.map((v) {
          return UploadImageModel.fromJson({'path': '', 'status': ''});
        }).take(widget.limit - idx)
      ];
      if (kIsWeb) {
        var list = result.files.take(widget.limit).toList();
        webFiles = [...webFiles, ...list];
        for (var i = 0; i < list.length; i++) {
          var bytes = list[i].bytes;
          try {
            ImageUploadRspModel? resp =
                await httpInstance.uploadImage(bytes!, (int count, int total) {
              logger.d("$count/$total");
            });
            images.value[i + idx].path = resp!.fileName!;
            images.value[i + idx].status = 'sucess';
            images.value = [...images.value];
          } catch (e) {
            images.value[i + idx].path = '';
            images.value[i + idx].status = 'error';
          }
        }
      } else {
        var list = result.paths.take(widget.limit).toList();
        appFiles = [...appFiles, ...list];
        for (var i = 0; i < list.length; i++) {
          Uint8List lll = await File(list[i]!).readAsBytes();

          try {
            ImageUploadRspModel? resp =
                await httpInstance.uploadImage(lll, (int count, int total) {
              logger.d("$count/$total");
            });
            images.value[i + idx].path = resp!.fileName!;
            images.value[i + idx].status = 'success';
            images.value = [...images.value];
          } catch (e) {
            images.value[i + idx].path = '';
            images.value[i + idx].status = 'error';
          }
        }
      }
      var backList = images.value.map((v) {
        return v.path;
      }).toList();
      widget.success(List<String>.from(backList));
    }
  }

  void retransmit(int idx) async {
    if (kIsWeb) {
      var bytes = webFiles[idx].bytes;
      images.value[idx].path = '';
      images.value[idx].status = '';
      images.value = [...images.value];
      try {
        ImageUploadRspModel? resp =
            await httpInstance.uploadImage(bytes!, (int count, int total) {
          logger.d("$count/$total");
        });
        images.value[idx].path = resp!.fileName!;
        images.value[idx].status = 'sucess';
        images.value = [...images.value];
      } catch (e) {
        images.value[idx].path = '';
        images.value[idx].status = 'error';
      }
    } else {
      images.value[idx].path = '';
      images.value[idx].status = '';
      images.value = [...images.value];
      Uint8List lll = await File(appFiles[idx]!).readAsBytes();
      try {
        ImageUploadRspModel? resp =
            await httpInstance.uploadImage(lll, (int count, int total) {
          logger.d("$count/$total");
        });
        images.value[idx].path = resp!.fileName!;
        images.value[idx].status = 'success';
        images.value = [...images.value];
      } catch (e) {
        images.value[idx].path = '';
        images.value[idx].status = 'error';
      }
    }
  }

  @override
  void initState() {
    super.initState();
  }

  Widget _buildBtn() {
    return Container(
      width: widget.width ??
          (widget.isCover
              ? 160.w
              : widget.isVertical == true
                  ? 106.w
                  : 104.w),
      height: widget.height ??
          (widget.isCover
              ? 213.w
              : widget.isVertical == true
                  ? 137.w
                  : 104.w),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: widget.borderRadius ?? Styles.borderRadius.all(4.w),
        image: DecorationImage(
          scale: widget.defaultImageScale,
          image: AssetImage(
            widget.defaultImage ??
                (widget.isCover
                    ? AppImagePath.community_add_image
                    : widget.isVertical == true
                        ? AppImagePath.community_add_image
                        : AppImagePath.community_add_image),
          ),
        ),
      ),
    ).onOpaqueTap(() {
      getPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: images,
        builder: (context, value, child) {
          return Wrap(
            spacing: 7.w,
            runSpacing: 7.w,
            children: [
              ...value.asMap().entries.map((v) {
                return Stack(
                  children: [
                    Container(
                      width: widget.width ??
                          (widget.isCover
                              ? 160.w
                              : widget.isVertical == true
                                  ? 106.w
                                  : 104.w),
                      height: widget.height ??
                          (widget.isCover
                              ? 213.w
                              : widget.isVertical == true
                                  ? 137.w
                                  : 104.w),
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius:
                            widget.borderRadius ?? Styles.borderRadius.all(4.w),
                      ),
                      child: ImageView(src: v.value.path!),
                    ),
                    Positioned(
                        child: v.value.status!.isEmpty
                            ? Container(
                                width: widget.width ??
                                    (widget.isCover
                                        ? 160.w
                                        : widget.isVertical == true
                                            ? 106.w
                                            : 104.w),
                                height: widget.height ??
                                    (widget.isCover
                                        ? 213.w
                                        : widget.isVertical == true
                                            ? 137.w
                                            : 104.w),
                                decoration: BoxDecoration(
                                    color: const Color.fromRGBO(0, 0, 0, 0.4),
                                    borderRadius: Styles.borderRadius.xs),
                                child: Container(
                                  margin: EdgeInsets.all(30.w),
                                  width: 10.w,
                                  height: 10.w,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 3,
                                    backgroundColor: Colors.white,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.green),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink()),
                    Positioned(
                        child: v.value.status == 'error'
                            ? Container(
                                width: widget.width ??
                                    (widget.isCover
                                        ? 160.w
                                        : widget.isVertical == true
                                            ? 106.w
                                            : 104.w),
                                height: widget.height ??
                                    (widget.isCover
                                        ? 213.w
                                        : widget.isVertical == true
                                            ? 137.w
                                            : 104.w),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: const Color.fromRGBO(0, 0, 0, 0.4),
                                    borderRadius: Styles.borderRadius.xs),
                                child: Text(
                                  '点击重传',
                                  style: TextStyle(
                                      color: COLOR.hexColor('#F52443'),
                                      fontSize: 15.w),
                                ),
                              ).onOpaqueTap(() {
                                var index = v.key;
                                retransmit(index);
                              })
                            : const SizedBox.shrink()),
                    v.value.status!.isNotEmpty
                        ? Positioned(
                            top: 3.w,
                            right: 3.w,
                            child: Image.asset(
                              widget.closeIcon ??
                                  AppImagePath.community_add_delete,
                              width: 20.w,
                              height: 20.w,
                            ).onOpaqueTap(() {
                              var index = v.key;
                              if (kIsWeb) {
                                webFiles.removeAt(index);
                              } else {
                                appFiles.removeAt(index);
                              }
                              images.value.removeAt(index);
                              images.value = [...images.value];
                              var backList = images.value.map((v) {
                                return v.path;
                              }).toList();
                              widget.success(List<String>.from(backList));
                            }))
                        : const SizedBox.shrink()
                  ],
                );
              }),
              value.length < widget.limit
                  ? _buildBtn()
                  : const SizedBox.shrink()
            ],
          );
        });
  }
}
