import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/widgets/either_future_view.dart';
import '../../domain/entities/gallery_image.dart';
import '../../domain/usecases/get_gallery_images_usecase.dart';
import '../widgets/gallery_grid_layout.dart';
import '../widgets/gallery_loading_view.dart';
import '../widgets/gallery_photo.dart';
import 'image_viewer_view.dart';

class GalleryView extends StatefulWidget {
  const GalleryView({super.key});

  @override
  State<GalleryView> createState() => _GalleryViewState();
}

class _GalleryViewState extends State<GalleryView> {
  late Future<Either<Failure, List<GalleryImage>>> _imagesFuture;

  @override
  void initState() {
    super.initState();
    _imagesFuture = getIt<GetGalleryImagesUseCase>()();
  }

  void _retry() {
    setState(() {
      _imagesFuture = getIt<GetGalleryImagesUseCase>()();
    });
  }

  void _openImage(GalleryImage image) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ImageViewerView(image: image)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return EitherFutureView<List<GalleryImage>>(
      future: _imagesFuture,
      onRetry: _retry,
      loadingView: const GalleryLoadingView(),
      builder: (context, images) {
        if (images.isEmpty) {
          return const Center(child: Text('No photos yet.'));
        }

        return GridView.builder(
          padding: galleryGridPadding,
          gridDelegate: galleryGridDelegate,
          itemCount: images.length,
          itemBuilder: (context, index) {
            final image = images[index];

            return GestureDetector(
              key: ValueKey(image.id),
              onTap: () => _openImage(image),
              child: GalleryPhoto(image: image),
            );
          },
        );
      },
    );
  }
}
