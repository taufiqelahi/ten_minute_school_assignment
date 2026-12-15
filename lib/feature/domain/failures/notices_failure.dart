/// Domain-level failures. The UI maps these to friendly copy and never shows
/// a raw error.
sealed class NoticesFailure implements Exception {
  const NoticesFailure();
}

final class NetworkFailure extends NoticesFailure {
  const NetworkFailure();
}

final class ServerFailure extends NoticesFailure {
  const ServerFailure();
}

final class UnknownFailure extends NoticesFailure {
  const UnknownFailure();
}
