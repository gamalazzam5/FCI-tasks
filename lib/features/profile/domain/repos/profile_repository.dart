import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/post.dart';
import '../entities/user.dart';

abstract interface class ProfileRepository {
  Future<Either<Failure, User>> getUser();

  Future<Either<Failure, List<Post>>> getUserPosts();
}
