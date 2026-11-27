import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/guard_request.dart';
import '../../domain/entities/post.dart';
import '../../domain/entities/user.dart';
import '../../domain/repos/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._dataSource);

  final ProfileRemoteDataSource _dataSource;

  @override
  Future<Either<Failure, User>> getUser() {
    return guardRequest<User>(_dataSource.getUser);
  }

  @override
  Future<Either<Failure, List<Post>>> getUserPosts() {
    return guardRequest<List<Post>>(_dataSource.getUserPosts);
  }
}
