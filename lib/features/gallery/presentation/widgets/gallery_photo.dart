import 'package:flutter/material.dart';

import '../../../../core/widgets/shimmer_network_image.dart';
import '../../domain/entities/gallery_image.dart';

/// A gallery photo wrapped in a [Hero], used by both the grid and the full
/// screen viewer so their tags always match.
class GalleryPhoto extends StatelessWidget {
  const GalleryPhoto({required this.image, super.key});

  final GalleryImage image;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'gallery-image-${image.id}',
      child: ShimmerNetworkImage(
        url: image.url,
        semanticLabel: 'Photo by ${image.author}',
        errorWidget: const ColoredBox(
          color: Color(0xFFEEEEEE),
          child: Icon(Icons.broken_image),
        ),
      ),
    );
  }
}
