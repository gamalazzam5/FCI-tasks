import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/gallery/data/datasources/gallery_remote_data_source.dart';
import '../../features/gallery/data/repos/gallery_repository_impl.dart';
import '../../features/gallery/domain/repos/gallery_repository.dart';
import '../../features/gallery/domain/usecases/get_gallery_images_usecase.dart';
import '../../features/profile/data/datasources/profile_remote_data_source.dart';
import '../../features/profile/data/repos/profile_repository_impl.dart';
import '../../features/profile/domain/repos/profile_repository.dart';
import '../../features/profile/domain/usecases/get_user_posts_usecase.dart';
import '../../features/profile/domain/usecases/get_user_usecase.dart';
import '../network/api_client.dart';

final getIt = GetIt.instance;

/// [client] can be replaced with a fake one in tests.
void setupDependencies({http.Client? client}) {
  getIt
    ..registerLazySingleton<http.Client>(() => client ?? http.Client())
    ..registerLazySingleton(() => ApiClient(getIt()))
    // Profile
    ..registerLazySingleton(() => ProfileRemoteDataSource(getIt()))
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(getIt()),
    )
    ..registerLazySingleton(() => GetUserUseCase(getIt()))
    ..registerLazySingleton(() => GetUserPostsUseCase(getIt()))
    // Gallery
    ..registerLazySingleton(() => GalleryRemoteDataSource(getIt()))
    ..registerLazySingleton<GalleryRepository>(
      () => GalleryRepositoryImpl(getIt()),
    )
    ..registerLazySingleton(() => GetGalleryImagesUseCase(getIt()));
}
