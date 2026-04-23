import '../repositories/auth_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';

class ForgotPasswordUseCase {
  final AuthRepository _repo;
  ForgotPasswordUseCase(this._repo);

  Future<Result<void>> call(String email) {
    if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email)) {
      return Future.value(
          const Err(ValidationFailure('Invalid email format')));
    }
    return _repo.forgotPassword(email);
  }
}
