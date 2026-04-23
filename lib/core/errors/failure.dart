sealed class Failure {
  const Failure();
}

class NetworkFailure extends Failure {
  const NetworkFailure();
}

class CacheFailure extends Failure {
  const CacheFailure();
}

class AuthFailure extends Failure {
  const AuthFailure();
}

class ServerFailure extends Failure {
  final int code;
  const ServerFailure(this.code);
}

class UnknownFailure extends Failure {
  const UnknownFailure();
}

class ValidationFailure extends Failure {
  final String message;
  const ValidationFailure(this.message);
}
