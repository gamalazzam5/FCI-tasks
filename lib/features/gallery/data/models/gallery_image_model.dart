import '../../../../core/network/api_endpoints.dart';
import '../../domain/entities/gallery_image.dart';

class GalleryImageModel extends GalleryImage {
  const GalleryImageModel({
    required super.id,
    required super.author,
    required super.url,
  });

  factory GalleryImageModel.fromJson(Object? json) {
    if (json case {'id': final String id, 'author': final String author}) {
      return GalleryImageModel(
        id: id,
        author: author,
        url: ApiEndpoints.galleryImage(id),
      );
    }

    throw const FormatException('Invalid gallery image JSON');
  }
}
