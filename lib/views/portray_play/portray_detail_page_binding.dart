import 'package:get/get.dart';
import 'package:tik_tok_app/views/portray_play/portray_detail_page_controller.dart';

class PortrayDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PortrayDetailPageController());
  }
}
