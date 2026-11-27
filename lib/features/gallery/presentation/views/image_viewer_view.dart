import 'package:flutter/material.dart';

import '../../domain/entities/gallery_image.dart';
import '../widgets/gallery_photo.dart';

class ImageViewerView extends StatelessWidget {
  const ImageViewerView({required this.image, super.key});

  final GalleryImage image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Photo by ${image.author}'),
      ),
      body: SafeArea(
        child: Center(
          child: AspectRatio(aspectRatio: 1, child: GalleryPhoto(image: image)),
        ),
      ),
    );
  }
}
