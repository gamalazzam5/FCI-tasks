import 'package:flutter/material.dart';

import 'shimmer/shimmer.dart';
import 'shimmer/shimmer_box.dart';

/// A network image that shows a shimmer until its first frame is ready.
class ShimmerNetworkImage extends StatelessWidget {
  const ShimmerNetworkImage({
    required this.url,
    required this.semanticLabel,
    required this.errorWidget,
    this.width,
    this.height,
    super.key,
  });

  final String url;

  final String semanticLabel;

  /// Shown instead of the image when it can't be loaded.
  final Widget errorWidget;

  final double? width;

  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      semanticLabel: semanticLabel,
      // frameBuilder is used because loadingBuilder reports no progress
      // before the first bytes arrive, which leaves a blank gap.
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) return child;

        return SizedBox(
          width: width,
          height: height,
          child: const Shimmer(child: ShimmerBox(radius: 0)),
        );
      },
      errorBuilder: (context, error, stackTrace) => errorWidget,
    );
  }
}
