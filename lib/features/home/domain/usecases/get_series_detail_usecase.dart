import '../entities/series.dart';
import '../repositories/content_repository.dart';
import '../../../../core/utils/result.dart';

class GetSeriesDetailUseCase {
  final ContentRepository _repo;
  GetSeriesDetailUseCase(this._repo);
  Future<Result<Series>> call(String id) => _repo.getSeriesDetail(id);
}
