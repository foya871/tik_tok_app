import 'package:get/get.dart';
import 'controller.dart';

class ComicsListPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ComicsListController());
  }
}
