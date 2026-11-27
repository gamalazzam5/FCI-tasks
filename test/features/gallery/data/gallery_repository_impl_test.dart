import 'package:fci_tasks/core/error/failures.dart';
import 'package:fci_tasks/core/network/api_client.dart';
import 'package:fci_tasks/features/gallery/data/datasources/gallery_remote_data_source.dart';
import 'package:fci_tasks/features/gallery/data/repos/gallery_repository_impl.dart';
import 'package:fci_tasks/features/gallery/domain/entities/gallery_image.dart';
import 'package:fci_tasks/features/gallery/domain/usecases/get_gallery_images_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

import '../../../helpers/fake_api.dart';

GetGalleryImagesUseCase useCaseWith(MockClient client) {
  return GetGalleryImagesUseCase(
    GalleryRepositoryImpl(GalleryRemoteDataSource(ApiClient(client))),
  );
}

void main() {
  test('requests 12 images and builds 300x300 image links', () async {
    Uri? requested;
    final useCase = useCaseWith(
      MockClient((request) async {
        requested = request.url;
        return jsonResponse(galleryJson);
      }),
    );

    final result = await useCase();

    final images = result.getOrElse(() => <GalleryImage>[]);
    expect(requested.toString(), 'https://picsum.photos/v2/list?limit=12');
    expect(images.first.url, 'https://picsum.photos/id/10/300/300');
    expect(images.first.author, 'Paul');
  });

  test('an unexpected JSON shape becomes an InvalidDataFailure', () async {
    final useCase = useCaseWith(
      MockClient((_) async => jsonResponse({'images': <Object>[]})),
    );

    final result = await useCase();

    expect(result.fold((f) => f, (_) => null), isA<InvalidDataFailure>());
  });
}
