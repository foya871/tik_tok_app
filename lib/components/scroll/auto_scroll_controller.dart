import 'dart:async';

import 'package:flutter/material.dart';

class AutoScrollController extends ScrollController {
  double _stepExtent;
  final Duration autoScrollInterval;
  final bool animate;
  final Duration animateDuration;
  final Curve animateCurve;

  late final Timer _timer;

  void resetStepExtent(double extent) => _stepExtent = extent;

  AutoScrollController({
    double stepExtent = 0, // 为0不会滚动
    this.autoScrollInterval = const Duration(seconds: 3),
    this.animate = true,
    this.animateDuration = const Duration(seconds: 1),
    this.animateCurve = Curves.ease,
  }) : _stepExtent = stepExtent {
    _timer = Timer.periodic(autoScrollInterval, (_) {
      if (_stepExtent <= 0 || positions.isEmpty) return;
      final currentOffset = offset;
      late double to;
      if (currentOffset == position.maxScrollExtent) {
        to = 0;
      } else {
        to = ((currentOffset ~/ _stepExtent) + 1) * _stepExtent;
        if (to.toInt() == currentOffset.toInt()) {
          to += _stepExtent;
        }
      }

      if (animate) {
        animateTo(to, duration: animateDuration, curve: animateCurve);
      } else {
        jumpTo(to);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
