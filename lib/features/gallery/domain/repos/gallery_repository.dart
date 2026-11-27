import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/gallery_image.dart';

abstract interface class GalleryRepository {
  Future<Either<Failure, List<GalleryImage>>> getImages();
}
