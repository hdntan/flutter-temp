import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/episode.dart';
import '../../domain/entities/series.dart';
import '../../domain/usecases/get_episodes_usecase.dart';
import '../../domain/usecases/get_series_detail_usecase.dart';
import '../../domain/usecases/get_series_list_usecase.dart';
import '../../domain/usecases/refresh_content_usecase.dart';
import '../../domain/usecases/search_episodes_usecase.dart';
import '../../data/datasources/content_remote_datasource.dart';
import '../../data/datasources/mock_content_datasource.dart';
import '../../data/repositories/content_repository_impl.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/errors/app_exception.dart';
part 'content_notifier.g.dart';

@Riverpod(keepAlive: true)
ContentRepositoryImpl contentRepository(Ref ref) {
  final repo = ContentRepositoryImpl(
    remote: AppConfig.useMock ? null : ContentRemoteDataSource(ref.watch(dioClientProvider)),
    mock: AppConfig.useMock ? MockContentDataSource() : null,
  );
  ref.onDispose(repo.dispose);
  return repo;
}

@Riverpod(keepAlive: true)
GetSeriesListUseCase getSeriesListUseCase(Ref ref) =>
    GetSeriesListUseCase(ref.watch(contentRepositoryProvider));

@Riverpod(keepAlive: true)
GetSeriesDetailUseCase getSeriesDetailUseCase(Ref ref) =>
    GetSeriesDetailUseCase(ref.watch(contentRepositoryProvider));

@Riverpod(keepAlive: true)
GetEpisodesUseCase getEpisodesUseCase(Ref ref) =>
    GetEpisodesUseCase(ref.watch(contentRepositoryProvider));

@Riverpod(keepAlive: true)
SearchEpisodesUseCase searchEpisodesUseCase(Ref ref) =>
    SearchEpisodesUseCase(ref.watch(contentRepositoryProvider));

@Riverpod(keepAlive: true)
RefreshContentUseCase refreshContentUseCase(Ref ref) =>
    RefreshContentUseCase(ref.watch(contentRepositoryProvider));

@Riverpod(keepAlive: true)
class SeriesListNotifier extends _$SeriesListNotifier {
  @override
  Stream<List<Series>> build() {
    // Trigger initial data load
    Future.microtask(() => ref.read(contentRepositoryProvider).refreshContent());
    return ref.read(getSeriesListUseCaseProvider).call();
  }

  Future<void> refresh() async {
    await ref.read(refreshContentUseCaseProvider).call();
  }
}

@riverpod
class SearchNotifier extends _$SearchNotifier {
  @override
  AsyncValue<List<Episode>> build() => const AsyncData([]);

  Future<void> search(String query) async {
    if (query.trim().length < 2) {
      state = const AsyncData([]);
      return;
    }
    state = const AsyncLoading();
    final result = await ref.read(searchEpisodesUseCaseProvider).call(query);
    state = result.when(
      ok: AsyncData.new,
      err: (f) => AsyncError(AppException(f), StackTrace.current),
    );
  }

  void clear() => state = const AsyncData([]);
}
