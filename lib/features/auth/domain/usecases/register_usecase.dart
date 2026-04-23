import '../repositories/auth_repository.dart';
import '../entities/user.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';

class RegisterUseCase {
  final AuthRepository _repo;
  RegisterUseCase(this._repo);

  Future<Result<User>> call(String email, String password, String name) {
    if (name.trim().isEmpty) {
      return Future.value(const Err(ValidationFailure('Name is required')));
    }
    if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email)) {
      return Future.value(
          const Err(ValidationFailure('Invalid email format')));
    }
    if (password.length < 6) {
      return Future.value(
          const Err(ValidationFailure('Password must be at least 6 characters')));
    }
    return _repo.register(email, password, name);
  }
}
