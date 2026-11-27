import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../error/failure_message.dart';
import '../error/failures.dart';
import 'error_retry_view.dart';

/// A [FutureBuilder] that handles the loading, error and success states of a
/// use case result.
class EitherFutureView<T> extends StatelessWidget {
  const EitherFutureView({
    required this.future,
    required this.onRetry,
    required this.loadingView,
    required this.builder,
    super.key,
  });

  final Future<Either<Failure, T>> future;

  final VoidCallback onRetry;

  final Widget loadingView;

  final Widget Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Either<Failure, T>>(
      future: future,
      builder: (context, snapshot) {
        // While retrying, the snapshot still holds the previous result,
        // so the connection state has to be checked first.
        if (snapshot.connectionState != ConnectionState.done) {
          return loadingView;
        }

        final result = snapshot.data;

        if (result == null) {
          return ErrorRetryView(
            message: failureMessage(const UnexpectedFailure()),
            onRetry: onRetry,
          );
        }

        return result.fold(
          (failure) => ErrorRetryView(
            message: failureMessage(failure),
            onRetry: onRetry,
          ),
          (data) => builder(context, data),
        );
      },
    );
  }
}
