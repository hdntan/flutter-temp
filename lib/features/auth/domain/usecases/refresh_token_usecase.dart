import '../repositories/auth_repository.dart';
import '../../../../core/utils/result.dart';

class RefreshTokenUseCase {
  final AuthRepository _repo;
  RefreshTokenUseCase(this._repo);

  Future<Result<void>> call() => _repo.refresh();
}
