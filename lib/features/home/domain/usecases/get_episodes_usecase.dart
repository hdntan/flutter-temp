import '../entities/episode.dart';
import '../repositories/content_repository.dart';
import '../../../../core/utils/result.dart';

class GetEpisodesUseCase {
  final ContentRepository _repo;
  GetEpisodesUseCase(this._repo);
  Future<Result<List<Episode>>> call(String seriesId) =>
      _repo.getEpisodes(seriesId);
}
