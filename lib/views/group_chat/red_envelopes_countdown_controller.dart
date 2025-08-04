import 'dart:async';
import 'package:get/get.dart';

class RedEnvelopesCountdownController extends GetxController {
  final _currentTime = DateTime.now().obs;

  DateTime get currentTime => _currentTime.value;

  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }

  void _startTimer() {
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      final now = DateTime.now();
      if (now.second != _currentTime.value.second) {
        _currentTime.value = now;
      }
    });
  }
}
