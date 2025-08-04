import 'package:get/get.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/comics_detail/controller.dart';

class ComicsDetailBindings extends Bindings {
  @override
  void dependencies() {
    int comicsId = Get.arguments['comicsId'];
    String tag = Utils.generateUniqueString("$comicsId");

    Get.lazyPut(() => ComicsDetailController(comicsId: comicsId), tag: tag);
  }
}
