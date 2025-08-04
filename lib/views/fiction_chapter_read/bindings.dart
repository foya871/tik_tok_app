import 'package:get/get.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class FictionChapterReadBindings extends Bindings {
  @override
  void dependencies() {
    int chapterId = Get.arguments['chapterId'];
    int fictionId = Get.arguments['fictionId'];
    String tag = Utils.generateUniqueString("$fictionId$chapterId");

    Get.lazyPut(
        () => FictionChapterReadController(
            chapterId: chapterId, fictionId: fictionId),
        tag: tag);
  }
}
