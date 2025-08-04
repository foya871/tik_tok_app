import 'package:flutter/material.dart';

class FixedExtentSnapScrollPhysics extends ScrollPhysics {
  final double snapExtent;
  const FixedExtentSnapScrollPhysics(this.snapExtent, {super.parent});

  @override
  ScrollPhysics applyTo(ScrollPhysics? ancestor) =>
      FixedExtentSnapScrollPhysics(
        snapExtent,
        parent: buildParent(ancestor),
      );

  @override
  Simulation? createBallisticSimulation(
      ScrollMetrics position, double velocity) {
    final target = _calculate(position);
    if (target == position.pixels) return null;
    return ScrollSpringSimulation(spring, position.pixels, target, velocity);
  }

  double _calculate(ScrollMetrics position) {
    final currentOffset = position.pixels;
    final int snapIndex = (currentOffset / snapExtent).round();
    final double target = snapIndex * snapExtent;
    return target.clamp(position.minScrollExtent, position.maxScrollExtent);
  }
}
