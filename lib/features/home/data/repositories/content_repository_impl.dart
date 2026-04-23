import 'dart:async';
import 'package:dio/dio.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/episode.dart';
import '../../domain/entities/series.dart';
import '../../domain/repositories/content_repository.dart';
import '../datasources/content_remote_datasource.dart';
import '../datasources/mock_content_datasource.dart';

class ContentRepositoryImpl implements ContentRepository {
  final ContentRemoteDataSource? _remote;
  final MockContentDataSource? _mock;

  final _controller = StreamController<List<Series>>.broadcast();
  List<Series> _cache = [];

  ContentRepositoryImpl({
    ContentRemoteDataSource? remote,
    MockContentDataSource? mock,
  })  : _remote = remote,
        _mock = mock;

  @override
  Stream<List<Series>> watchSeries() async* {
    if (_cache.isNotEmpty) yield _cache;
    yield* _controller.stream;
  }

  @override
  Future<Result<void>> refreshContent() async {
    try {
      final dtos = AppConfig.useMock
          ? await _mock!.getSeries()
          : await _remote!.getSeries();
      _cache = dtos.map((d) => d.toEntity()).toList();
      _controller.add(_cache);
      return const Ok(null);
    } on DioException {
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<Series>> getSeriesDetail(String id) async {
    try {
      final dto = AppConfig.useMock
          ? await _mock!.getSeriesDetail(id)
          : await _remote!.getSeriesDetail(id);
      return Ok(dto.toEntity());
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const Err(CacheFailure());
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<List<Episode>>> getEpisodes(String seriesId) async {
    try {
      final dtos = AppConfig.useMock
          ? await _mock!.getEpisodes(seriesId)
          : await _remote!.getEpisodes(seriesId);
      return Ok(dtos.map((d) => d.toEntity()).toList());
    } on DioException {
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<List<Episode>>> searchEpisodes(String query) async {
    try {
      final dtos = AppConfig.useMock
          ? await _mock!.searchEpisodes(query)
          : await _remote!.searchEpisodes(query);
      return Ok(dtos.map((d) => d.toEntity()).toList());
    } on DioException {
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  void dispose() {
    _controller.close();
  }
}
