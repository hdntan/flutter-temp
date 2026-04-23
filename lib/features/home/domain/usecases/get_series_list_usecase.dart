import '../entities/series.dart';
import '../repositories/content_repository.dart';

class GetSeriesListUseCase {
  final ContentRepository _repo;
  GetSeriesListUseCase(this._repo);
  Stream<List<Series>> call() => _repo.watchSeries();
}
