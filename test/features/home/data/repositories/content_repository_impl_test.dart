import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_template/core/config/app_config.dart';
import 'package:flutter_app_template/core/utils/result.dart';
import 'package:flutter_app_template/features/home/data/datasources/mock_content_datasource.dart';
import 'package:flutter_app_template/features/home/data/repositories/content_repository_impl.dart';

void main() {
  late ContentRepositoryImpl repo;

  setUp(() {
    AppConfig.init(Flavor.dev);
    repo = ContentRepositoryImpl(mock: MockContentDataSource());
  });

  tearDown(() => repo.dispose());

  group('ContentRepositoryImpl (mock mode)', () {
    test('refreshContent emits series list to watchSeries stream', () async {
      final emitted = <int>[];
      final sub = repo.watchSeries().listen((series) => emitted.add(series.length));

      await repo.refreshContent();
      await Future.delayed(const Duration(milliseconds: 50));
      sub.cancel();

      expect(emitted, isNotEmpty);
      expect(emitted.first, equals(3));
    });

    test('refreshContent returns Ok on success', () async {
      final result = await repo.refreshContent();
      expect(result, isA<Ok<dynamic>>());
    });

    test('getSeriesDetail returns series by id', () async {
      final result = await repo.getSeriesDetail('series-1');
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value.id, equals('series-1'));
    });

    test('getSeriesDetail returns CacheFailure for unknown id', () async {
      final result = await repo.getSeriesDetail('unknown-id');
      expect(result, isA<Err<dynamic>>());
    });

    test('getEpisodes returns episodes for a series', () async {
      final result = await repo.getEpisodes('series-1');
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value, isNotEmpty);
    });

    test('searchEpisodes returns matching episodes', () async {
      final result = await repo.searchEpisodes('flutter');
      expect(result, isA<Ok<dynamic>>());
      final episodes = (result as Ok).value;
      expect(episodes.isNotEmpty, isTrue);
    });

    test('searchEpisodes returns empty for no match', () async {
      final result = await repo.searchEpisodes('zzzyyyxxx');
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value, isEmpty);
    });
  });
}
