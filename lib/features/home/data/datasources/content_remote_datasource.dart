import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/series_dto.dart';
import '../models/episode_dto.dart';
part 'content_remote_datasource.g.dart';

@RestApi()
abstract class ContentRemoteDataSource {
  factory ContentRemoteDataSource(Dio dio) = _ContentRemoteDataSource;

  @GET('/series')
  Future<List<SeriesDto>> getSeries();

  @GET('/series/{id}')
  Future<SeriesDto> getSeriesDetail(@Path('id') String id);

  @GET('/series/{id}/episodes')
  Future<List<EpisodeDto>> getEpisodes(@Path('id') String seriesId);

  @GET('/episodes/search')
  Future<List<EpisodeDto>> searchEpisodes(@Query('q') String query);
}
