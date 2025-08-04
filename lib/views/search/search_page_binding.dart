import 'package:get/get.dart';
import 'package:tik_tok_app/modules/video_comment_module/controller.dart';
import 'package:tik_tok_app/utils/utils.dart';
import 'package:tik_tok_app/views/search/search_page_controller.dart';

class SearchPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.create<SearchPageController>(() => SearchPageController(),
        tag: "search_page");
  }
}
