import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app_template/core/utils/result.dart';
import 'package:flutter_app_template/features/home/domain/usecases/search_episodes_usecase.dart';
import 'package:flutter_app_template/features/home/presentation/providers/content_notifier.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockContentRepository mockRepo;

  setUp(() {
    mockRepo = MockContentRepository();
    when(() => mockRepo.watchSeries()).thenAnswer((_) => const Stream.empty());
    when(() => mockRepo.refreshContent()).thenAnswer((_) async => const Ok(null));
    when(() => mockRepo.searchEpisodes(any()))
        .thenAnswer((_) async => const Ok([]));
  });

  ProviderContainer makeContainer() => ProviderContainer(overrides: [
        searchEpisodesUseCaseProvider
            .overrideWithValue(SearchEpisodesUseCase(mockRepo)),
      ]);

  group('SearchNotifier', () {
    test('initial state is empty list', () {
      final container = makeContainer();
      addTearDown(container.dispose);

      final state = container.read(searchProvider);
      expect(state, isA<AsyncData<dynamic>>());
      expect((state as AsyncData).value, isEmpty);
    });

    test('query shorter than 2 chars returns empty without calling repo', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(searchProvider.notifier).search('a');

      expect((container.read(searchProvider) as AsyncData).value, isEmpty);
      verifyNever(() => mockRepo.searchEpisodes(any()));
    });

    test('valid query calls repo and updates state', () async {
      when(() => mockRepo.searchEpisodes('flutter'))
          .thenAnswer((_) async => const Ok([kTestEpisode]));

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(searchProvider.notifier).search('flutter');

      final state = container.read(searchProvider);
      expect(state, isA<AsyncData<dynamic>>());
      expect((state as AsyncData).value, hasLength(1));
    });

    test('clear resets to empty list', () async {
      when(() => mockRepo.searchEpisodes('flutter'))
          .thenAnswer((_) async => const Ok([kTestEpisode]));

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(searchProvider.notifier).search('flutter');
      container.read(searchProvider.notifier).clear();

      expect((container.read(searchProvider) as AsyncData).value, isEmpty);
    });
  });
}
