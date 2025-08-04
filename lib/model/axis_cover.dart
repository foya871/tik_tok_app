enum CoverImgAxis { horizontal, vertical, verticalFirst }

abstract class AxisCover {
  String get hCover;
  String get vCover;
  String coverByAxis(CoverImgAxis axis) => switch (axis) {
        CoverImgAxis.horizontal => hCover,
        CoverImgAxis.vertical => vCover,
        CoverImgAxis.verticalFirst => vCover.isNotEmpty ? vCover : hCover,
      };
}
