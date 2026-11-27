import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/post.dart';
import '../repos/profile_repository.dart';

class GetUserPostsUseCase {
  const GetUserPostsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Either<Failure, List<Post>>> call() => _repository.getUserPosts();
}
