import '../repositories/auth_repository.dart';
import '../../../../core/utils/result.dart';

class LogoutUseCase {
  final AuthRepository _repo;
  LogoutUseCase(this._repo);

  Future<Result<void>> call() => _repo.logout();
}
