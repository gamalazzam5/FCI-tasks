import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repos/profile_repository.dart';

class GetUserUseCase {
  const GetUserUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Either<Failure, User>> call() => _repository.getUser();
}
