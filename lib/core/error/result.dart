import 'package:flutter/widgets.dart';
/// Base class for all recoverable, typed failures.
///
/// Each concrete failure carries a stable [code] and typed [params] (never a
/// localized string). Call sites switch exhaustively on the failure with no
/// `default:` branch. Only bugs throw; recoverable failures are values.
sealed class Failure implements Exception {
  /// Stable machine-readable code (e.g. `user-not-found`, `validation-error`).
  final String code;

  /// Typed parameters for rendering a user message at the presentation edge.
  final Map<String, Object?> params;

  const Failure({
    required this.code,
    this.params = const {},
  });

  /// Human-readable message for the current locale (filled in by the UI layer).
  String message(BuildContext context) => code;

  @override
  String toString() => 'Failure($code${params.isEmpty ? '' : ' $params'})';
}

/// A failure carrying no additional params.
abstract class Failure0 extends Failure {
  const Failure0({required super.code, super.params = const {}});
}

/// Generic server failure.
class ServerFailure extends Failure0 {
  const ServerFailure({super.code = 'server-error', super.params});
}

/// Validation failure carrying field-level params.
class ValidationFailure extends Failure0 {
  const ValidationFailure({super.code = 'validation-error', super.params});
}

/// Not-found failure.
class NotFoundFailure extends Failure0 {
  const NotFoundFailure({super.code = 'not-found', super.params});
}

/// Unauthorized / permission failure.
class UnauthorizedFailure extends Failure0 {
  const UnauthorizedFailure({super.code = 'unauthorized', super.params});
}

/// Unknown failure wrapper.
class UnknownFailure extends Failure0 {
  const UnknownFailure({super.code = 'unknown', super.params});
}

/// A typed result spine: either a success [value] or a [failure].
///
/// Recovered failures are values — callers `switch` exhaustively rather than
/// catching. Implemented by [Ok] and [Err].
sealed class Result<T, F extends Failure> {
  const Result();

  /// Map over both cases, producing [U].
  R when<R>({
    required R Function(T value) ok,
    required R Function(F failure) err,
  });
}

/// Successful result carrying a value.
final class Ok<T, F extends Failure> extends Result<T, F> {
  @override
  final T value;
  const Ok(this.value);

  @override
  R when<R>({
    required R Function(T value) ok,
    required R Function(F failure) err,
  }) =>
      ok(value);
}

/// Failed result carrying a typed failure.
final class Err<T, F extends Failure> extends Result<T, F> {
  @override
  final F failure;
  const Err(this.failure);

  @override
  R when<R>({
    required R Function(T value) ok,
    required R Function(F failure) err,
  }) =>
      err(failure);
}
