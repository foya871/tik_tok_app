import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/fiction_chapter_detail_model/fiction_chapter_detail_model.dart';
import 'package:tik_tok_app/model/fiction_detail_model/fiction_detail_model.dart';
import 'package:tik_tok_app/routes/routes.dart';

class FictionChapterReadController extends GetxController {
  int chapterId;
  final int fictionId;

  FictionChapterReadController(
      {required this.chapterId, required this.fictionId});

  final Rx<FictionDetailModel> fictionDetail =
      Rx<FictionDetailModel>(FictionDetailModel());

  final Rx<FictionChapterDetailModel> chapterDetail =
      Rx<FictionChapterDetailModel>(FictionChapterDetailModel());

  final ScrollController scrollController = ScrollController();

  final Rx<double> scrollOffset = Rx<double>(0);

  final Rx<String> textContent = Rx<String>("");

  bool get isShowJumpButtons =>
      fictionDetail.value.chapters?.length != null &&
      fictionDetail.value.chapters?.length != 1;

  void getFictionDetail() async {
    try {
      FictionDetailModel? result = await httpInstance.get<FictionDetailModel>(
          url: "fiction/base/info",
          queryMap: {
            "fictionId": fictionId,
          },
          complete: FictionDetailModel.fromJson);
      if (result != null) {
        fictionDetail.value = result;
      }
      if (chapterId == 0) {
        getChapterDetail(result?.chapters?.first.chapterId ?? 0);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void getChapterDetail(int chapterId) async {
    if (chapterId == 0) {
      return;
    }
    try {
      FictionChapterDetailModel? result =
          await httpInstance.get<FictionChapterDetailModel>(
              url: "fiction/base/chapterInfo",
              queryMap: {
                "chapterId": chapterId,
                "fictionId": fictionId,
              },
              complete: FictionChapterDetailModel.fromJson);
      if (result != null) {
        chapterDetail.value = result;
        getChapterContent(result.playPath ?? "");
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];

    // 如果文本包含换行符，则按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n');
    } else {
      // 否则，按指定字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = (i + chunkSize < text.length) ? i + chunkSize : text.length;
        chunks.add(text.substring(i, end));
      }
    }

    // 重新计算每个段落，确保它们不超过指定字数
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        // 如果分割后的段落超过指定字数，再次按字数分割
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end =
              (i + chunkSize < chunk.length) ? i + chunkSize : chunk.length;
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }

    return finalChunks;
  }

  void getChapterContent(String playPath) async {
    if (playPath.isEmpty) {
      return;
    }
    try {
      const firstLength = 100;
      const String keyyyy = 'a';
      final key = utf8.encode(keyyyy);

      final resp = await Dio(BaseOptions(
        responseType: ResponseType.bytes,
      )).get(playPath);

      if (resp.statusCode == 200) {
        Uint8List novelContent = resp.data;
        for (int i = 0; i < firstLength; i++) {
          novelContent[i] ^= key[i % key.length];
        }
        String str = const Utf8Decoder().convert(novelContent);

        var list = _splitText(str, 200);
        var content = StringBuffer();
        for (var text in list) {
          content.write(text);
          content.write("\n");
        }
        textContent.value = content.toString();
      }
      return null;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void go2BeforeChapter() {
    if (chapterId == 0) {
      chapterId = fictionDetail.value.chapters?.first.chapterId ?? 0;
    }
    var currentChapterIndex = fictionDetail.value.chapters
        ?.indexWhere((element) => element.chapterId == chapterId);

    if (currentChapterIndex == 0) {
      return;
    }
    var beforeChapterId =
        fictionDetail.value.chapters?[currentChapterIndex! - 1].chapterId;
    if (beforeChapterId == null) {
      return;
    }

    Get.toFictionChapterReadByChapterId(
        fictionId: fictionId, chapterId: beforeChapterId);
  }

  void go2NextChapter() {
    if (chapterId == 0) {
      chapterId = fictionDetail.value.chapters?.first.chapterId ?? 0;
    }
    var currentChapterIndex = fictionDetail.value.chapters
        ?.indexWhere((element) => element.chapterId == chapterId);

    // currentChapterIndex有效性检查
    if ((currentChapterIndex ?? 0) < 0 ||
        fictionDetail.value.chapters?.lastOrNull?.chapterId == chapterId) {
      return;
    }
    var nextChapterId =
        fictionDetail.value.chapters?[currentChapterIndex! + 1].chapterId;
    if (nextChapterId == null) {
      return;
    }

    Get.toFictionChapterReadByChapterId(
        fictionId: fictionId, chapterId: nextChapterId);
  }

  void showChapterList() {}

  @override
  void onInit() {
    getFictionDetail();
    if (chapterId != 0) {
      getChapterDetail(chapterId);
    }
    scrollController.addListener(() {
      scrollOffset.value = scrollController.offset;
    });
    super.onInit();
  }
}
