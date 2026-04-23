import '../repositories/auth_repository.dart';
import '../entities/user.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';

class LoginUseCase {
  final AuthRepository _repo;
  LoginUseCase(this._repo);

  Future<Result<User>> call(String email, String password) {
    if (!_isValidEmail(email)) {
      return Future.value(
          const Err(ValidationFailure('Invalid email format')));
    }
    if (password.length < 6) {
      return Future.value(
          const Err(ValidationFailure('Password must be at least 6 characters')));
    }
    return _repo.login(email, password);
  }

  bool _isValidEmail(String email) =>
      RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email);
}
