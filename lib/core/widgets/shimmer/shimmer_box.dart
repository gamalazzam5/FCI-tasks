import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// A placeholder shape to put inside a `Shimmer`. A side without a size fills
/// the space its parent allows.
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    this.width,
    this.height,
    this.radius = 8,
    this.shape = BoxShape.rectangle,
    super.key,
  });

  const ShimmerBox.circle({required double size, super.key})
    : width = size,
      height = size,
      radius = 0,
      shape = BoxShape.circle;

  final double? width;

  final double? height;

  final double radius;

  final BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        shape: shape,
        borderRadius: shape == BoxShape.circle
            ? null
            : BorderRadius.circular(radius),
      ),
    );
  }
}
