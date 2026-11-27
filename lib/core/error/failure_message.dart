import 'failures.dart';

/// Maps a [Failure] to a message that can be shown to the user.
String failureMessage(Failure failure) => switch (failure) {
  NetworkFailure() =>
    'Could not reach the server. Check your internet connection.',
  ServerFailure(:final statusCode) =>
    'The server returned an error ($statusCode). Please try again.',
  InvalidDataFailure() => 'The server sent data we could not read.',
  UnexpectedFailure() => 'Something went wrong. Please try again.',
};
