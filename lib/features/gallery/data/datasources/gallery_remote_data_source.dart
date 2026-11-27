import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/gallery_image_model.dart';

class GalleryRemoteDataSource {
  const GalleryRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<List<GalleryImageModel>> getImages() async {
    final json = await _apiClient.getJson(ApiEndpoints.galleryImages);

    if (json case final List<dynamic> images) {
      return images.map(GalleryImageModel.fromJson).toList();
    }

    throw const FormatException('Invalid gallery JSON');
  }
}
