import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../error/failures.dart';
import 'api_client.dart';

/// Runs a data source call and converts anything it throws into a [Failure].
Future<Either<Failure, T>> guardRequest<T>(Future<T> Function() request) async {
  try {
    return Right(await request());
  } on ServerException catch (e) {
    return Left(ServerFailure(e.statusCode));
  } on http.ClientException {
    return const Left(NetworkFailure());
  } on TimeoutException {
    return const Left(NetworkFailure());
  } on FormatException {
    return const Left(InvalidDataFailure());
  } on Exception {
    return const Left(UnexpectedFailure());
  }
}
