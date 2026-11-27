/// Typed errors returned by repositories. Pure Dart, safe for the domain layer.
sealed class Failure {
  const Failure();
}

/// The request never got a response (offline, DNS error, timeout).
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// The server answered with a non-success status code.
final class ServerFailure extends Failure {
  const ServerFailure(this.statusCode);

  final int statusCode;
}

/// The response body was not in the expected format.
final class InvalidDataFailure extends Failure {
  const InvalidDataFailure();
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure();
}
