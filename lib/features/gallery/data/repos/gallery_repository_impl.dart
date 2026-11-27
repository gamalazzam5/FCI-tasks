import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/guard_request.dart';
import '../../domain/entities/gallery_image.dart';
import '../../domain/repos/gallery_repository.dart';
import '../datasources/gallery_remote_data_source.dart';

class GalleryRepositoryImpl implements GalleryRepository {
  const GalleryRepositoryImpl(this._dataSource);

  final GalleryRemoteDataSource _dataSource;

  @override
  Future<Either<Failure, List<GalleryImage>>> getImages() {
    return guardRequest<List<GalleryImage>>(_dataSource.getImages);
  }
}
