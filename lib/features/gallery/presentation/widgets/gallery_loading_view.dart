import 'package:flutter/material.dart';

import '../../../../core/widgets/shimmer/shimmer.dart';
import '../../../../core/widgets/shimmer/shimmer_box.dart';
import 'gallery_grid_layout.dart';

class GalleryLoadingView extends StatelessWidget {
  const GalleryLoadingView({super.key});

  // Matches the number of images requested from the API
  static const _placeholderCount = 12;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading gallery',
      child: Shimmer(
        child: GridView.builder(
          padding: galleryGridPadding,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: galleryGridDelegate,
          itemCount: _placeholderCount,
          itemBuilder: (context, index) => const ShimmerBox(radius: 0),
        ),
      ),
    );
  }
}
