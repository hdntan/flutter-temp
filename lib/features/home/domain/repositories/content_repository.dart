import '../entities/series.dart';
import '../entities/episode.dart';
import '../../../../core/utils/result.dart';

abstract class ContentRepository {
  Stream<List<Series>> watchSeries();
  Future<Result<Series>> getSeriesDetail(String id);
  Future<Result<List<Episode>>> getEpisodes(String seriesId);
  Future<Result<List<Episode>>> searchEpisodes(String query);
  Future<Result<void>> refreshContent();
}
