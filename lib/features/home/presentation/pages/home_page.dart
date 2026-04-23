import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/content_notifier.dart';
import '../widgets/empty_state.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/series_card.dart';
import '../widgets/episode_list_item.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/enums/media_type.dart';
import '../../../../features/player/domain/entities/media_item.dart';
import '../../../../features/player/presentation/providers/media_notifier.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final seriesAsync = ref.watch(seriesListProvider);
    final searchState = ref.watch(searchProvider);
    final isSearching = _searchQuery.length >= 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchBarWidget(
              onChanged: (q) {
                setState(() => _searchQuery = q);
                ref.read(searchProvider.notifier).search(q);
              },
              onClear: () {
                setState(() => _searchQuery = '');
                ref.read(searchProvider.notifier).clear();
              },
            ),
          ),
          Expanded(
            child: isSearching
                ? _SearchResults(searchState: searchState)
                : _SeriesList(
                    seriesAsync: seriesAsync,
                    onRefresh: () =>
                        ref.read(seriesListProvider.notifier).refresh(),
                  ),
          ),
        ],
      ),
    );
  }
}

class _SeriesList extends StatelessWidget {
  final AsyncValue<List> seriesAsync;
  final Future<void> Function() onRefresh;

  const _SeriesList({required this.seriesAsync, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return seriesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load content',
        subtitle: e.toString(),
        action: TextButton(
          onPressed: onRefresh,
          child: const Text('Retry'),
        ),
      ),
      data: (series) {
        if (series.isEmpty) {
          return EmptyState(
            icon: Icons.library_books_outlined,
            title: 'No content yet',
            subtitle: 'Pull to refresh',
            action: TextButton(
              onPressed: onRefresh,
              child: const Text('Refresh'),
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: onRefresh,
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: series.length,
            itemBuilder: (ctx, i) {
              final s = series[i];
              return SeriesCard(
                series: s,
                onTap: () => ctx.push(RouteNames.seriesDetail(s.id)),
              );
            },
          ),
        );
      },
    );
  }
}

class _SearchResults extends ConsumerWidget {
  final AsyncValue searchState;

  const _SearchResults({required this.searchState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return searchState.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => EmptyState(
        icon: Icons.search_off,
        title: 'Search failed',
        subtitle: e.toString(),
      ),
      data: (episodes) {
        if (episodes.isEmpty) {
          return const EmptyState(
            icon: Icons.search_off,
            title: 'No results',
            subtitle: 'Try a different search term',
          );
        }
        return ListView.builder(
          itemCount: episodes.length,
          itemBuilder: (ctx, i) {
            final ep = episodes[i];
            return EpisodeListItem(
              episode: ep,
              onTap: () {
                ref.read(mediaProvider.notifier).play(MediaItem(
                      id: ep.id,
                      title: ep.title,
                      mediaUrl: ep.mediaUrl,
                      type: ep.type,
                      thumbnailUrl: ep.thumbnailUrl,
                    ));
                if (ep.type == MediaType.video) {
                  context.push(RouteNames.playerFull);
                }
              },
            );
          },
        );
      },
    );
  }
}
