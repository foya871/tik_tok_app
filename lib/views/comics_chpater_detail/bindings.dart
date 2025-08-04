import 'package:get/get.dart';
import 'package:tik_tok_app/utils/utils.dart';

import 'controller.dart';

class ComicsChapterDetailBindings extends Bindings {
  @override
  void dependencies() {
    int chapterId = Get.arguments['chapterId'];
    int comicsId = Get.arguments['comicsId'];
    String tag = Utils.generateUniqueString("$comicsId$chapterId");

    Get.lazyPut(
        () => ComicsChapterDetailController(
            chapterId: chapterId, comicsId: comicsId),
        tag: tag);
  }
}
