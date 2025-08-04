import 'package:get/get.dart';

import 'controller.dart';

class VideoStationMoreBinding implements Bindings {
  @override
  void dependencies() {
    int stationId = int.parse(Get.parameters['stationId'] ?? '0');
    int stationVideoMark = int.parse(Get.parameters['stationVideoMark'] ?? '0');
    Get.lazyPut<VideoStationMoreController>(
        () => VideoStationMoreController(
            stationId: stationId, stationVideoMark: stationVideoMark),
        tag: "station_$stationId");
  }
}
