import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/gallery_image.dart';
import '../repos/gallery_repository.dart';

class GetGalleryImagesUseCase {
  const GetGalleryImagesUseCase(this._repository);

  final GalleryRepository _repository;

  Future<Either<Failure, List<GalleryImage>>> call() => _repository.getImages();
}
