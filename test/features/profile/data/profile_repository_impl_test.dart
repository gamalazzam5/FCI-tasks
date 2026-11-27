import 'dart:async';

import 'package:fci_tasks/core/error/failures.dart';
import 'package:fci_tasks/core/network/api_client.dart';
import 'package:fci_tasks/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:fci_tasks/features/profile/data/repos/profile_repository_impl.dart';
import 'package:fci_tasks/features/profile/domain/entities/post.dart';
import 'package:fci_tasks/features/profile/domain/entities/user.dart';
import 'package:fci_tasks/features/profile/domain/usecases/get_user_posts_usecase.dart';
import 'package:fci_tasks/features/profile/domain/usecases/get_user_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../../../helpers/fake_api.dart';

ProfileRepositoryImpl repositoryWith(
  MockClientHandler handler, {
  Duration timeout = const Duration(seconds: 15),
}) {
  return ProfileRepositoryImpl(
    ProfileRemoteDataSource(ApiClient(MockClient(handler), timeout: timeout)),
  );
}

Future<Failure?> userFailure(MockClientHandler handler) async {
  final result = await repositoryWith(handler).getUser();
  return result.fold((failure) => failure, (_) => null);
}

void main() {
  test('GetUserUseCase returns the parsed user', () async {
    final repository = repositoryWith((r) async => successResponse(r));

    final result = await GetUserUseCase(repository)();

    final user = result.getOrElse(() => throw StateError('expected a user'));
    expect(user, isA<User>());
    expect(user.fullName, 'Emily Johnson');
    expect(user.email, 'emily@example.com');
    expect(user.imageUrl, 'https://example.com/emily.png');
  });

  test('GetUserPostsUseCase returns the parsed posts', () async {
    final repository = repositoryWith((r) async => successResponse(r));

    final result = await GetUserPostsUseCase(repository)();

    final posts = result.getOrElse(() => <Post>[]);
    expect(posts.single.title, 'First post');
    expect(posts.single.body, 'First body');
  });

  test('a non-200 status becomes a ServerFailure', () async {
    final failure = await userFailure((_) async => jsonResponse(null, 500));

    expect(failure, isA<ServerFailure>());
    expect((failure! as ServerFailure).statusCode, 500);
  });

  test('a connection error becomes a NetworkFailure', () async {
    final failure = await userFailure(
      (_) async => throw http.ClientException('offline'),
    );

    expect(failure, isA<NetworkFailure>());
  });

  test('a request that times out becomes a NetworkFailure', () async {
    final repository = repositoryWith(
      (_) => Completer<http.Response>().future,
      timeout: Duration.zero,
    );

    final result = await repository.getUser();

    expect(result.fold((f) => f, (_) => null), isA<NetworkFailure>());
  });

  test('a body that is not JSON becomes an InvalidDataFailure', () async {
    final failure = await userFailure(
      (_) async => http.Response('<html></html>', 200),
    );

    expect(failure, isA<InvalidDataFailure>());
  });

  test('JSON with missing fields becomes an InvalidDataFailure', () async {
    final failure = await userFailure((_) async => jsonResponse({'id': 1}));

    expect(failure, isA<InvalidDataFailure>());
  });
}
