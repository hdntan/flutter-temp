import '../entities/episode.dart';
import '../repositories/content_repository.dart';
import '../../../../core/utils/result.dart';

class SearchEpisodesUseCase {
  final ContentRepository _repo;
  SearchEpisodesUseCase(this._repo);

  Future<Result<List<Episode>>> call(String query) {
    if (query.trim().length < 2) return Future.value(const Ok([]));
    return _repo.searchEpisodes(query.trim());
  }
}
