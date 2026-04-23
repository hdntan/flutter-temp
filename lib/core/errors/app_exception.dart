import 'failure.dart';

class AppException implements Exception {
  final Failure failure;
  final StackTrace? stackTrace;

  const AppException(this.failure, [this.stackTrace]);

  @override
  String toString() => 'AppException: $failure';
}
