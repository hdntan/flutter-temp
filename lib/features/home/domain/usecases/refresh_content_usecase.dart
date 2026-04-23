import '../repositories/content_repository.dart';
import '../../../../core/utils/result.dart';

class RefreshContentUseCase {
  final ContentRepository _repo;
  RefreshContentUseCase(this._repo);

  Future<Result<void>> call() => _repo.refreshContent();
}
